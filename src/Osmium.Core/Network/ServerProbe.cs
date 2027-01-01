using System.Diagnostics;
using System.Net;
using System.Net.Http;
using System.Net.Security;
using System.Net.Sockets;
using System.Security.Authentication;
using System.Security.Cryptography;
using System.Text.Json;

namespace Osmium.Core.Network;

public enum ServerRegion { Unknown, Mainland, HongKongMacau, Taiwan, Other }
public enum ServerFailure { Dns, Timeout, Tls, Cert, HostMismatch, Redirect, Denied, Service, Network, Invalid, Verify }
public enum ServerAdvice { International, Proxy, Slow, Unavailable, Restricted }

public sealed record ServerHealth(string Origin, ServerRegion Region, bool Verified,
    IReadOnlyList<int> Samples, ServerFailure? Failure)
{
    public bool Unsafe => Failure is ServerFailure.Tls or ServerFailure.Cert or ServerFailure.HostMismatch or ServerFailure.Verify;
    public bool Restricted => Unsafe || Failure is ServerFailure.Redirect or ServerFailure.Denied or ServerFailure.Invalid;
    public bool Available => Samples.Count != 0 && !Restricted;
    public bool Stable => Available && Samples.Count >= 2;
    public int? Latency => Samples.Count == 0 ? null : Samples.Order().ElementAt(Samples.Count / 2);
}

public sealed record ServerComparison(ServerHealth Optimized, ServerHealth International,
    IReadOnlyList<ServerRegion> LocalVotes, bool Limited = false, bool PreferMainland = false)
{
    public bool Restricted => Limited || PreferMainland || Optimized.Restricted || International.Restricted;

    public ServerRegion Local
    {
        get
        {
            return LocalVotes.Where(region => region != ServerRegion.Unknown)
                .GroupBy(region => region)
                .OrderByDescending(group => group.Count())
                .ThenByDescending(group => Optimized.Verified && group.Key == Optimized.Region)
                .ThenByDescending(group => International.Verified && group.Key == International.Region)
                .Select(group => group.Key)
                .FirstOrDefault(ServerRegion.Unknown);
        }
    }

    private ServerRegion RegionalPreference => Local != ServerRegion.Unknown ? Local
        : Optimized.Region == International.Region || International.Region == ServerRegion.Unknown
            ? Optimized.Region
            : Optimized.Region == ServerRegion.Unknown ? International.Region : ServerRegion.Unknown;

    public bool Mainland => Local == ServerRegion.Mainland ||
        Local == ServerRegion.Unknown &&
        (Optimized.Region == ServerRegion.Mainland || International.Region == ServerRegion.Mainland);

    public bool RoutedAbroad => Local == ServerRegion.Mainland &&
        LocalVotes.Count(region => region == ServerRegion.Mainland) >= 2 &&
        Optimized.Region is not (ServerRegion.Mainland or ServerRegion.Unknown) && Optimized.Verified;

    public bool Split => Optimized.Region != ServerRegion.Unknown && International.Region != ServerRegion.Unknown &&
        Optimized.Region != International.Region;

    private static bool ClearlyFaster(ServerHealth left, ServerHealth right) =>
        left.Stable && right.Available && left.Latency is int a && right.Latency is int b &&
        b >= 180 && b - a >= 80 && b >= a * 1.5;

    public ServerHealth? Recommended
    {
        get
        {
            if (Restricted) return Optimized.Stable ? Optimized : null;
            if (!Optimized.Available && !International.Available) return null;
            if (Optimized.Available != International.Available) return Optimized.Available ? Optimized : International;
            if (Optimized.Stable != International.Stable) return Optimized.Stable ? Optimized : International;
            if (!Optimized.Stable) return null;
            if (ClearlyFaster(International, Optimized)) return International;
            if (ClearlyFaster(Optimized, International)) return Optimized;
            if (Mainland || RegionalPreference == ServerRegion.HongKongMacau) return Optimized;
            if (RegionalPreference == ServerRegion.Taiwan && International.Latency <= Optimized.Latency + 35) return International;
            if (International.Latency < Optimized.Latency) return International;
            return Optimized.Latency < International.Latency ? Optimized : null;
        }
    }

    public ServerAdvice? Advice(string address)
    {
        var endpoint = OfficialServers.Official(address);
        var best = Recommended;
        if (endpoint == null || best?.Origin == endpoint) return null;
        if (Restricted && endpoint == OfficialServers.International) return ServerAdvice.Restricted;
        if (best is not { Stable: true }) return null;
        var selected = endpoint == OfficialServers.International ? International : Optimized;
        if (!selected.Available) return ServerAdvice.Unavailable;
        if (endpoint == OfficialServers.Optimized && RoutedAbroad) return ServerAdvice.Proxy;
        if (endpoint == OfficialServers.International && Mainland) return ServerAdvice.International;
        return !selected.Stable || ClearlyFaster(best, selected) ? ServerAdvice.Slow : null;
    }
}

public sealed record AddressFamilyCheck(ServerRegion Region, long? Dns, long? Tcp, long? Tls, ServerFailure? Failure, bool Verified = false);

public static partial class ServerProbe
{
    private static readonly string[] Providers =
    [
        "https://ip9.com.cn/get",
        "https://www.i5p.com/api/ip",
        "https://api.myipdns.com/?lang=cn"
    ];

    private sealed class CheckError(ServerFailure reason) : Exception
    {
        internal ServerFailure Reason { get; } = reason;
    }

    private sealed class Measurement
    {
        public long? Dns;
        public long? Tcp;
        public long? Tls;
        public ServerFailure? CertificateError;
    }

    internal static ServerFailure? CertificateIssue(bool hasCertificate, SslPolicyErrors errors)
    {
        if (hasCertificate && errors == SslPolicyErrors.None) return null;
        return errors.HasFlag(SslPolicyErrors.RemoteCertificateNameMismatch)
            ? ServerFailure.HostMismatch : ServerFailure.Cert;
    }

    public static ServerFailure? CertificateIssue(Exception error)
    {
        for (Exception? current = error; current != null; current = current.InnerException)
        {
            var message = current.Message;
            if (message.Contains("RemoteCertificateNameMismatch", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("hostname mismatch", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("certificate name mismatch", StringComparison.OrdinalIgnoreCase) ||
                (uint)current.HResult is 0x800B010F or 0x80090322) return ServerFailure.HostMismatch;
            if (message.Contains("RemoteCertificateChainErrors", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("UntrustedRoot", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("PartialChain", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("unable to get local issuer", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("certificate_verify_failed", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("certificate verify failed", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("self signed certificate", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("certificate has expired", StringComparison.OrdinalIgnoreCase) ||
                message.Contains("SEC_E_UNTRUSTED_ROOT", StringComparison.OrdinalIgnoreCase) ||
                (uint)current.HResult is 0x800B0109 or 0x800B010A or 0x800B0101 or 0x80090325 or 0x80090328)
                return ServerFailure.Cert;
        }
        return error is AuthenticationException or HttpRequestException { HttpRequestError: HttpRequestError.SecureConnectionError }
            || error.GetBaseException() is AuthenticationException ? ServerFailure.Tls : null;
    }

    private static ServerFailure Classify(Exception error, Measurement measurement) =>
        measurement.CertificateError ?? CertificateIssue(error) ?? error switch
        {
            CheckError invalid => invalid.Reason,
            OperationCanceledException or TimeoutException => ServerFailure.Timeout,
            HttpRequestException { HttpRequestError: HttpRequestError.NameResolutionError } => ServerFailure.Dns,
            JsonException or InvalidOperationException or InvalidDataException => ServerFailure.Invalid,
            _ when error.GetBaseException() is SocketException
                { SocketErrorCode: SocketError.HostNotFound or SocketError.NoData or SocketError.TryAgain } => ServerFailure.Dns,
            _ => ServerFailure.Network
        };

    private static HttpClient Client(Measurement measurement, AddressFamily? family = null, bool diagnostic = false,
        Func<SocketsHttpConnectionContext, CancellationToken, ValueTask<Stream>>? connect = null)
    {
        var handler = new SocketsHttpHandler
        {
            AllowAutoRedirect = false,
            UseCookies = false,
            Proxy = LocalProxyPolicy.Instance,
            ConnectCallback = connect,
            ConnectTimeout = TimeSpan.FromMilliseconds(diagnostic ? 6500 : 2500),
            MaxResponseHeadersLength = 16
        };
        handler.SslOptions.RemoteCertificateValidationCallback = (_, certificate, _, errors) =>
        {
            var issue = CertificateIssue(certificate != null, errors);
            measurement.CertificateError = issue;
            return !issue.HasValue;
        };
        if (family.HasValue)
        {
            var watch = new Stopwatch();
            handler.ConnectCallback = async (context, ct) =>
            {
                var endpoint = context.DnsEndPoint;
                if (!string.Equals(context.InitialRequestMessage.RequestUri?.Host, endpoint.Host, StringComparison.OrdinalIgnoreCase))
                    throw new CheckError(ServerFailure.Network);
                watch.Restart();
                var addresses = await Dns.GetHostAddressesAsync(endpoint.Host, family.Value, ct).ConfigureAwait(false);
                measurement.Dns = watch.ElapsedMilliseconds;
                if (addresses.Length == 0) throw new SocketException((int)SocketError.NoData);
                var socket = new Socket(family.Value, SocketType.Stream, ProtocolType.Tcp);
                try
                {
                    watch.Restart();
                    await socket.ConnectAsync(addresses, endpoint.Port, ct).ConfigureAwait(false);
                    measurement.Tcp = watch.ElapsedMilliseconds;
                    watch.Restart();
                    return new NetworkStream(socket, ownsSocket: true);
                }
                catch
                {
                    socket.Dispose();
                    throw;
                }
            };
            handler.PlaintextStreamFilter = (context, _) =>
            {
                measurement.Tls = watch.ElapsedMilliseconds;
                return ValueTask.FromResult(context.PlaintextStream);
            };
        }
        var client = new HttpClient(handler)
        {
            MaxResponseContentBufferSize = 8192,
            Timeout = TimeSpan.FromSeconds(diagnostic ? 8 : 4)
        };
        client.DefaultRequestHeaders.CacheControl = new() { NoCache = true };
        client.DefaultRequestHeaders.Accept.ParseAdd("application/json");
        client.DefaultRequestHeaders.AcceptEncoding.ParseAdd("identity");
        return client;
    }

    private static async Task<JsonElement> ReadAsync(HttpClient client, string address, CancellationToken ct,
        bool provider = false, Action<int>? status = null, bool acceptUnavailable = false)
    {
        using var deadline = CancellationTokenSource.CreateLinkedTokenSource(ct);
        deadline.CancelAfter(client.Timeout);
        using var response = await client.GetAsync(address, HttpCompletionOption.ResponseHeadersRead, deadline.Token)
            .ConfigureAwait(false);
        status?.Invoke((int)response.StatusCode);
        if (response.StatusCode != HttpStatusCode.OK && !(acceptUnavailable && response.StatusCode == HttpStatusCode.ServiceUnavailable))
        {
            throw new CheckError((int)response.StatusCode switch
            {
                >= 300 and < 400 => ServerFailure.Redirect,
                401 or 403 or 407 => ServerFailure.Denied,
                429 => ServerFailure.Service,
                >= 500 => ServerFailure.Service,
                _ => ServerFailure.Invalid
            });
        }
        var type = response.Content.Headers.ContentType?.MediaType;
        if (!provider && !string.Equals(type, "application/json", StringComparison.OrdinalIgnoreCase))
            throw new CheckError(type == "text/html" ? ServerFailure.Redirect : ServerFailure.Invalid);
        int limit = provider ? 8192 : 1024;
        if (response.Content.Headers.ContentLength > limit) throw new CheckError(ServerFailure.Invalid);
        await using var body = await response.Content.ReadAsStreamAsync(deadline.Token).ConfigureAwait(false);
        var bytes = new byte[limit + 1];
        int length = await body.ReadAtLeastAsync(bytes, bytes.Length, false, deadline.Token).ConfigureAwait(false);
        if (length > limit) throw new CheckError(ServerFailure.Invalid);
        using var json = JsonDocument.Parse(bytes.AsMemory(0, length), new JsonDocumentOptions { MaxDepth = 8 });
        return json.RootElement.Clone();
    }

    private static string Field(JsonElement item, string field) =>
        item.ValueKind == JsonValueKind.Object && item.TryGetProperty(field, out var value) &&
        value.ValueKind == JsonValueKind.String ? value.GetString() ?? "" : "";

    internal static ServerRegion ProviderRegion(JsonElement json)
    {
        if (json.ValueKind != JsonValueKind.Object) return ServerRegion.Unknown;
        var data = json.TryGetProperty("data", out var inner) ? inner : json;
        string ip = Field(data, "ip");
        if (!IPAddress.TryParse(ip, out var parsed) ||
            parsed.AddressFamily == AddressFamily.InterNetwork && ip.Count(c => c == '.') != 3)
            return ServerRegion.Unknown;
        var country = Field(data, "country");
        var code = Field(data, "ip_country_code");
        if (string.IsNullOrEmpty(code)) code = Field(data, "country_code");
        code = code.ToUpperInvariant();
        var place = string.Join(" ", Field(data, "province"), Field(data, "region"), Field(data, "city"), country);
        bool Match(string name) => place.Contains(name, StringComparison.OrdinalIgnoreCase);
        if (code == "TW" || Match("台湾") || Match("臺灣") || Match("Taiwan")) return ServerRegion.Taiwan;
        if (code is "HK" or "MO" || Match("香港") || Match("澳门") || Match("澳門") ||
            Match("Hong Kong") || Match("Macao") || Match("Macau")) return ServerRegion.HongKongMacau;
        if (code == "CN" || country is "中国" or "中国大陆" || country.Equals("China", StringComparison.OrdinalIgnoreCase))
            return ServerRegion.Mainland;
        return code.Length == 2 && code.All(char.IsAsciiLetter) && code is not ("ZZ" or "XX")
            ? ServerRegion.Other : ServerRegion.Unknown;
    }

    internal static bool PreferMainlandRoute(JsonElement json)
    {
        if (json.ValueKind != JsonValueKind.Object) return false;
        var data = json.TryGetProperty("data", out var inner) ? inner : json;
        var area = Field(data, "province") + " " + Field(data, "region");
        return area.Contains("新疆", StringComparison.Ordinal) ||
            area.Contains("Xinjiang", StringComparison.OrdinalIgnoreCase);
    }

    private static async Task<(ServerRegion Region, bool PreferMainland)> ProviderAsync(string address, CancellationToken ct)
    {
        try
        {
            using var client = Client(new Measurement());
            var data = await ReadAsync(client, address, ct, true).ConfigureAwait(false);
            var region = ProviderRegion(data);
            return (region, region == ServerRegion.Mainland && PreferMainlandRoute(data));
        }
        catch (Exception) when (!ct.IsCancellationRequested) { return (ServerRegion.Unknown, false); }
    }

    private static async Task<(ServerRegion Region, bool Verified)> RegionAsync(HttpClient client,
        string origin, CancellationToken ct, Action<int>? status = null)
    {
        string id = Convert.ToHexStringLower(RandomNumberGenerator.GetBytes(16));
        var json = await ReadAsync(client, origin + "/api/network/region?probe=" + id, ct, status: status).ConfigureAwait(false);
        if (!json.TryGetProperty("ok", out var ok) || ok.ValueKind != JsonValueKind.True ||
            !json.TryGetProperty("code", out var code) || !code.TryGetInt32(out int value) || value != 0 ||
            !json.TryGetProperty("data", out var data) || Field(data, "probe") != id || Field(data, "origin") != origin ||
            !data.TryGetProperty("verified", out var verified) || verified.ValueKind is not (JsonValueKind.True or JsonValueKind.False))
            throw new CheckError(ServerFailure.Verify);
        var region = Field(data, "region") switch
        {
            "mainland" => ServerRegion.Mainland,
            "other" when Field(data, "area") == "hk-mo" => ServerRegion.HongKongMacau,
            "other" when Field(data, "area") == "tw" => ServerRegion.Taiwan,
            "other" => ServerRegion.Other,
            "unknown" => ServerRegion.Unknown,
            _ => throw new CheckError(ServerFailure.Verify)
        };
        return (region, verified.GetBoolean());
    }

    public static async Task<AddressFamilyCheck> DetailsAsync(string origin, AddressFamily? family, CancellationToken ct)
    {
        if (!OfficialServers.IsOfficial(origin)) throw new ArgumentOutOfRangeException(nameof(origin));
        var measurement = new Measurement();
        try
        {
            using var client = Client(measurement, family);
            var data = await RegionAsync(client, origin, ct).ConfigureAwait(false);
            return new AddressFamilyCheck(data.Region, measurement.Dns, measurement.Tcp, measurement.Tls, null, data.Verified);
        }
        catch (Exception ex) when (!ct.IsCancellationRequested)
        {
            return new AddressFamilyCheck(ServerRegion.Unknown, measurement.Dns, measurement.Tcp, measurement.Tls,
                Classify(ex, measurement));
        }
    }

    private static async Task<ServerHealth> HealthAsync(string origin, CancellationToken ct)
    {
        var regionTask = DetailsAsync(origin, null, ct);
        var samples = new List<int>(3);
        var measurement = new Measurement();
        ServerFailure? failure = null;
        using var client = Client(measurement);
        using var deadline = CancellationTokenSource.CreateLinkedTokenSource(ct);
        deadline.CancelAfter(TimeSpan.FromSeconds(4));
        for (int i = 0; i < 3 && !deadline.IsCancellationRequested; i++)
        {
            using var sample = CancellationTokenSource.CreateLinkedTokenSource(deadline.Token);
            sample.CancelAfter(TimeSpan.FromMilliseconds(1900));
            var watch = Stopwatch.StartNew();
            try
            {
                var health = await ReadAsync(client, origin + "/health", sample.Token).ConfigureAwait(false);
                if (!health.TryGetProperty("ok", out var ok) || ok.ValueKind != JsonValueKind.True ||
                    !health.TryGetProperty("code", out var code) || !code.TryGetInt32(out int value) || value != 0)
                    throw new CheckError(ServerFailure.Invalid);
                samples.Add((int)Math.Max(1L, watch.ElapsedMilliseconds));
            }
            catch (Exception error) when (!ct.IsCancellationRequested)
            {
                failure = Classify(error, measurement);
                if (failure is not (ServerFailure.Network or ServerFailure.Timeout)) break;
            }
        }
        var region = await regionTask.ConfigureAwait(false);
        if (region.Failure is ServerFailure.Cert or ServerFailure.HostMismatch or ServerFailure.Tls or ServerFailure.Verify ||
            failure is not (ServerFailure.Cert or ServerFailure.HostMismatch or ServerFailure.Tls) &&
            region.Failure is ServerFailure.Denied or ServerFailure.Invalid or ServerFailure.Redirect)
            failure = region.Failure;
        return new ServerHealth(origin, region.Region, region.Verified, samples, failure);
    }

    public static async Task<ServerComparison> CompareAsync(CancellationToken ct)
    {
        var optimized = HealthAsync(OfficialServers.Optimized, ct);
        var international = HealthAsync(OfficialServers.International, ct);
        var votes = Task.WhenAll(Providers.Select(address => ProviderAsync(address, ct)));
        await Task.WhenAll(optimized, international, votes).ConfigureAwait(false);
        var answers = await votes.ConfigureAwait(false);
        return new ServerComparison(await optimized.ConfigureAwait(false), await international.ConfigureAwait(false),
            answers.Select(answer => answer.Region).ToArray(),
            PreferMainland: answers.Count(answer => answer.PreferMainland) >= 2);
    }
}
