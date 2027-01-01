using System.Collections.Concurrent;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Org.BouncyCastle.Math.EC.Rfc8032;

namespace Osmium.Core.Network;

public static class ServerTrust
{
    private const string OfficialKey = "ytXUp2-Ubs64w0IeRivqCr39Q-wwQ_7ca_i-MpB-Idc";
    private static readonly HttpClient Probe = new(new HttpClientHandler
    {
        Proxy = LocalProxyPolicy.Instance,
        AllowAutoRedirect = false,
        UseCookies = false
    }) { Timeout = TimeSpan.FromSeconds(9) };
    private static readonly SemaphoreSlim Gate = new(1, 1);
    private static readonly ConcurrentDictionary<string, (string Key, long Until)> Verified = new();

    public static string Origin(string address)
    {
        if (!OfficialServers.TryNormalize(address, out var normalized)) throw new InvalidDataException();
        var url = new Uri(normalized);
        return new UriBuilder(url) { Host = url.IdnHost }.Uri.GetLeftPart(UriPartial.Authority);
    }

    public static string Domain(string address)
    {
        string origin = Origin(address);
        return OfficialServers.IsOfficial(origin) ? OfficialServers.Optimized : origin;
    }

    public static string Suffix(string address) => OfficialServers.IsOfficial(address) ? string.Empty :
        "-" + Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(Domain(address)))).ToLowerInvariant();

    public static string NewSeed() => Convert.ToBase64String(RandomNumberGenerator.GetBytes(32));

    private static string Encode(byte[] bytes) => Convert.ToBase64String(bytes).TrimEnd('=').Replace('+', '-').Replace('/', '_');
    private static byte[] Decode(string text, int length)
    {
        var bytes = Convert.FromBase64String(text.Replace('-', '+').Replace('_', '/').PadRight((text.Length + 3) / 4 * 4, '='));
        if (bytes.Length != length || Encode(bytes) != text) throw new InvalidDataException();
        return bytes;
    }

    public static async Task<string> VerifyAsync(string address, string? pin, CancellationToken ct, bool enrolling = false)
    {
        string origin = Origin(address);
        string? expected = OfficialServers.IsOfficial(origin) ? OfficialKey : pin;
        if (!enrolling && string.IsNullOrEmpty(expected)) throw new InvalidDataException();
        await Gate.WaitAsync(ct).ConfigureAwait(false);
        try
        {
            if (!enrolling && Verified.TryGetValue(origin, out var cached) &&
                cached.Until > Environment.TickCount64 && cached.Key == expected) return cached.Key;
            var nonce = Convert.ToHexString(RandomNumberGenerator.GetBytes(32)).ToLowerInvariant();
            using var response = await Probe.GetAsync(origin + "/api/auth/server-identity?nonce=" + nonce,
                HttpCompletionOption.ResponseHeadersRead, ct).ConfigureAwait(false);
            if (response.StatusCode != HttpStatusCode.OK) throw new InvalidDataException();
            using var deadline = CancellationTokenSource.CreateLinkedTokenSource(ct);
            deadline.CancelAfter(TimeSpan.FromSeconds(5));
            await response.Content.LoadIntoBufferAsync(4096, deadline.Token).ConfigureAwait(false);
            using var doc = JsonDocument.Parse(await response.Content.ReadAsByteArrayAsync(deadline.Token).ConfigureAwait(false));
            var root = doc.RootElement;
            var key = root.GetProperty("publicKey").GetString()!;
            var issued = root.GetProperty("issued").GetInt64();
            if (root.GetProperty("nonce").GetString() != nonce || root.GetProperty("origin").GetString() != origin ||
                Math.Abs(DateTimeOffset.UtcNow.ToUnixTimeSeconds() - issued) > 120 ||
                (!string.IsNullOrEmpty(expected) && key != expected) || (!OfficialServers.IsOfficial(origin) && key == OfficialKey))
                throw new InvalidDataException();
            var message = Encoding.UTF8.GetBytes(FormattableString.Invariant($"Osmium.Server.v1\n{origin}\n{nonce}\n{issued}"));
            var signature = Decode(root.GetProperty("signature").GetString()!, 64);
            if (!Ed25519.Verify(signature, 0, Decode(key, 32), 0, message, 0, message.Length))
                throw new InvalidDataException();
            if (Verified.Count >= 32) Verified.Clear();
            Verified[origin] = (key, Environment.TickCount64 + 60_000);
            return key;
        }
        finally { Gate.Release(); }
    }

    public static string Proof(string seed, string method, string target, string? token)
    {
        var secret = Convert.FromBase64String(seed);
        try
        {
            if (secret.Length != 32) throw new CryptographicException();
            byte[] pub = new byte[32];
            Ed25519.GeneratePublicKey(secret, 0, pub, 0);
            var head = new { typ = "dpop+jwt", alg = "EdDSA", jwk = new { kty = "OKP", crv = "Ed25519", x = Encode(pub) } };
            var claims = new Dictionary<string, object>
            {
                ["htm"] = method, ["htu"] = target, ["iat"] = DateTimeOffset.UtcNow.ToUnixTimeSeconds(),
                ["jti"] = Encode(RandomNumberGenerator.GetBytes(24))
            };
            if (!string.IsNullOrEmpty(token)) claims["ath"] = Encode(SHA256.HashData(Encoding.UTF8.GetBytes(token)));
            var content = Encode(JsonSerializer.SerializeToUtf8Bytes(head)) + "." + Encode(JsonSerializer.SerializeToUtf8Bytes(claims));
            var bytes = Encoding.ASCII.GetBytes(content);
            byte[] signature = new byte[64];
            Ed25519.Sign(secret, 0, bytes, 0, bytes.Length, signature, 0);
            return content + "." + Encode(signature);
        }
        finally { CryptographicOperations.ZeroMemory(secret); }
    }
}
