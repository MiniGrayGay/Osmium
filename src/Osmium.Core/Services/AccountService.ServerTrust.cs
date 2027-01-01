using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Osmium.Core.Network;

namespace Osmium.Core.Services;

public sealed partial class AccountService
{
    private readonly Dictionary<string, long> _issuedSessions = new();
    private bool _changingDomain;

    internal void FinishDomainChange()
    {
        lock (_sessionLock) _changingDomain = false;
    }

    private void RememberIssuedSession(string body, long generation)
    {
        try
        {
            using var json = JsonDocument.Parse(body);
            if (!json.RootElement.TryGetProperty("data", out var data) || data.ValueKind != JsonValueKind.Object) return;
            if (data.TryGetProperty("session", out var nested) && nested.ValueKind == JsonValueKind.Object) data = nested;
            if (!data.TryGetProperty("stoken", out var property) || property.GetString() is not { Length: > 0 } token) return;
            lock (_sessionLock)
            {
                if (_changingDomain || generation != _loginGeneration) return;
                if (_issuedSessions.Count >= 32) _issuedSessions.Clear();
                _issuedSessions[SessionDigest(token)] = generation;
            }
        }
        catch (Exception e) when (e is JsonException or InvalidOperationException) { }
    }

    private static string SessionDigest(string token) => Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(token)));

    public async Task AuthorizeDestinationAsync(HttpRequestMessage request, CancellationToken ct)
    {
        var uri = request.RequestUri ?? throw new HttpRequestException();
        var server = GetServiceBaseUri();
        var identity = _settings.Identity;
        var generation = LoginGeneration;
        if (!OfficialServers.IsAllowedOrigin(uri) || uri.Fragment.Length != 0 ||
            uri.GetLeftPart(UriPartial.Authority) != server.GetLeftPart(UriPartial.Authority) ||
            ServerTrust.Domain(server.AbsoluteUri) != identity.Domain)
            throw new HttpRequestException();
        await ServerTrust.VerifyAsync(server.AbsoluteUri, identity.ServerKey, ct).ConfigureAwait(false);
        lock (_sessionLock)
        {
            if (_changingDomain || generation != _loginGeneration || _settings.Identity != identity ||
                server != GetServiceBaseUri()) throw new HttpRequestException();
            var token = request.Headers.TryGetValues("X-LToken", out var access) ? access.Single()
                : request.Headers.TryGetValues("X-SToken", out var session) ? session.Single() : null;
            if (token != null && token != _ltoken && token != _stoken &&
                !_savedAccounts.Any(row => row.Origin == AccountOrigin && row.Stoken == token))
                throw new HttpRequestException();
            if (token != null || uri.AbsolutePath.StartsWith("/api/auth/", StringComparison.Ordinal) ||
                uri.AbsolutePath.StartsWith("/api/challenge/", StringComparison.Ordinal))
                request.Headers.Add("DPoP", ServerTrust.Proof(identity.SigningSeed, request.Method.Method,
                    uri.GetLeftPart(UriPartial.Path), token));
        }
    }
}
