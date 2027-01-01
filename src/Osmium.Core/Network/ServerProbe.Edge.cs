using System.Diagnostics;
using System.Net;
using System.Net.NetworkInformation;
using System.Net.Sockets;
using System.Security.Cryptography;
using System.Text.Json;
using System.Text.RegularExpressions;

namespace Osmium.Core.Network;

public enum EdgeSource { Connected, Candidate, Indirect, Unverified }

public sealed record EdgeMetrics(IReadOnlyList<int> Tcp, IReadOnlyList<int> Icmp, string? Region,
    int Locations = 0, EdgeSource Source = EdgeSource.Connected, ServerFailure? Failure = null,
    bool EchoAttempted = false)
{
    internal static readonly EdgeMetrics Empty = new([], [], null, Source: EdgeSource.Unverified);
    public int? TcpMs => Median(Tcp);
    public int? PingMs => Median(Icmp);

    private static int? Median(IReadOnlyList<int> samples) => samples.Count switch
    {
        0 => null,
        2 => (samples[0] + samples[1] + 1) / 2,
        _ => samples.Order().ElementAt(samples.Count / 2)
    };

    internal string Describe()
    {
        if (Source == EdgeSource.Indirect) return "Proxy or private route. Only API latency was measured.";
        if (Source == EdgeSource.Unverified) return $"No verified public CDN endpoint ({Failure}).";
        string peer = Source == EdgeSource.Candidate
            ? "Virtual address. Measurements use an HTTPS-verified public DNS candidate, not the original peer."
            : "Measurements use the connected HTTPS peer.";
        static string Times(IReadOnlyList<int> samples) => samples.Count == 0
            ? "unavailable" : string.Join(", ", samples) + " ms";
        string echo = EchoAttempted && Icmp.Count == 0 ? "no reply" : Times(Icmp);
        return $"{peer}\nTCPing (443): {Times(Tcp)}\nPing (ICMP echo): {echo}\nCDN region: {Locations} matching address reports.";
    }
}

public static partial class ServerProbe
{
    private static bool PublicPeer(IPAddress address)
    {
        if (address.AddressFamily == AddressFamily.InterNetwork)
            return RouteIpv4Resolver.IsPublic(address.ToString());
        var bytes = address.GetAddressBytes();
        return address.ScopeId == 0 && (bytes[0] & 0xe0) == 0x20 &&
            bytes is not [0x20, 0x01, 0x0d, 0xb8, ..] and not [0x3f, 0xff, <= 0x0f, ..];
    }

    public static async Task<EdgeMetrics> MeasureEdgeAsync(string origin, CancellationToken ct)
    {
        if (origin is not (OfficialServers.Optimized or OfficialServers.International))
            throw new ArgumentOutOfRangeException(nameof(origin));
        var uri = new Uri(origin);
        var measurement = new Measurement();
        try
        {
            if (!LocalProxyPolicy.Instance.IsBypassed(uri)) return EdgeMetrics.Empty with { Source = EdgeSource.Indirect };
            var address = await VerifyEdgeAsync(uri, null, measurement, ct).ConfigureAwait(false);
            var source = EdgeSource.Connected;
            if (!PublicPeer(address))
            {
                if (address.GetAddressBytes() is not [198, 18 or 19, _, _])
                    return EdgeMetrics.Empty with { Source = EdgeSource.Indirect };
                address = await ResolveEdgeCandidateAsync(uri, ct).ConfigureAwait(false);
                source = EdgeSource.Candidate;
            }
            using var window = CancellationTokenSource.CreateLinkedTokenSource(ct);
            window.CancelAfter(TimeSpan.FromMilliseconds(2700));
            var tcp = CollectAsync(address, false, window.Token);
            var ping = CollectAsync(address, true, window.Token);
            var location = EdgeLocationAsync(address, window.Token);
            await Task.WhenAll(tcp, ping, location).ConfigureAwait(false);
            var (name, count) = await location.ConfigureAwait(false);
            var (echo, attempted) = await ping.ConfigureAwait(false);
            return new((await tcp.ConfigureAwait(false)).Samples, echo, name, count, source, EchoAttempted: attempted);
        }
        catch (Exception error)
        {
            return EdgeMetrics.Empty with { Failure = Classify(error, measurement) };
        }
    }

    private static async Task<IPAddress> VerifyEdgeAsync(Uri uri, IPAddress? candidate, Measurement measurement, CancellationToken ct)
    {
        IPAddress? peer = null;
        using var client = Client(measurement, connect: async (context, token) =>
        {
            var endpoint = context.DnsEndPoint;
            if (endpoint.Port != 443 || !string.Equals(uri.Host, endpoint.Host, StringComparison.OrdinalIgnoreCase))
                throw new CheckError(ServerFailure.Network);
            var socket = new Socket(SocketType.Stream, ProtocolType.Tcp) { NoDelay = true };
            try
            {
                EndPoint destination = candidate == null ? endpoint : new IPEndPoint(candidate, 443);
                await socket.ConnectAsync(destination, token).ConfigureAwait(false);
                peer = (socket.RemoteEndPoint as IPEndPoint)?.Address;
                if (peer?.IsIPv4MappedToIPv6 == true) peer = peer.MapToIPv4();
                return new NetworkStream(socket, ownsSocket: true);
            }
            catch
            {
                socket.Dispose();
                throw;
            }
        });
        string origin = uri.GetLeftPart(UriPartial.Authority);
        var nonce = Convert.ToHexStringLower(RandomNumberGenerator.GetBytes(16));
        var json = await ReadAsync(client, origin + "/api/network/ping?probe=" + nonce, ct).ConfigureAwait(false);
        if (!json.TryGetProperty("ok", out var ok) || ok.ValueKind != JsonValueKind.True ||
            !json.TryGetProperty("code", out var code) || !code.TryGetInt32(out int value) || value != 0 ||
            !json.TryGetProperty("data", out var data) || Field(data, "probe") != nonce || Field(data, "origin") != origin ||
            peer == null || candidate != null && !peer.Equals(candidate))
            throw new CheckError(ServerFailure.Verify);
        return peer;
    }

    private static async Task<(List<int> Samples, bool Attempted)> CollectAsync(IPAddress peer, bool icmp, CancellationToken ct)
    {
        var samples = new List<int>(3);
        bool attempted = false;
        for (int i = 0; i < 3 && !ct.IsCancellationRequested; i++)
        {
            using var attempt = CancellationTokenSource.CreateLinkedTokenSource(ct);
            var timeout = TimeSpan.FromMilliseconds(850);
            attempt.CancelAfter(timeout);
            try
            {
                if (icmp)
                {
                    using var ping = new Ping();
                    var reply = await ping.SendPingAsync(peer, timeout, cancellationToken: attempt.Token).ConfigureAwait(false);
                    attempted = true;
                    if (reply.Status == IPStatus.Success && peer.Equals(reply.Address))
                        samples.Add((int)Math.Max(1L, reply.RoundtripTime));
                }
                else
                {
                    using var socket = new Socket(peer.AddressFamily, SocketType.Stream, ProtocolType.Tcp);
                    var start = Stopwatch.GetTimestamp();
                    await socket.ConnectAsync(peer, 443, attempt.Token).ConfigureAwait(false);
                    attempted = true;
                    samples.Add(Math.Max(1, (int)Math.Round(Stopwatch.GetElapsedTime(start).TotalMilliseconds)));
                }
            }
            catch (OperationCanceledException) { attempted |= !ct.IsCancellationRequested; }
            catch (SocketException) { }
            catch (Exception) { break; }
        }
        return (samples, attempted);
    }

    private static async Task<(string? Name, int Count)> EdgeLocationAsync(IPAddress peer, CancellationToken ct)
    {
        async Task<(string Area, string City)?> QueryAsync(string provider)
        {
            try
            {
                using var client = Client(new Measurement());
                var url = provider + (provider.Contains('?') ? "&ip=" : "?ip=") + Uri.EscapeDataString(peer.ToString());
                var json = await ReadAsync(client, url, ct, provider: true).ConfigureAwait(false);
                var data = json.TryGetProperty("data", out var nested) ? nested : json;
                if (!IPAddress.TryParse(Field(data, "ip"), out var reported) || !peer.Equals(reported)) return null;
                string Place(params string[] keys)
                {
                    foreach (var key in keys)
                    {
                        var name = Field(data, key).Trim();
                        if (name is "" or "未知" or "Unknown" or "unknown" or "N/A" or "0" || name.Length > 42 ||
                            !Regex.IsMatch(name, @"^[\p{L}][\p{L}\p{M} .'-]*$")) continue;
                        return Regex.Replace(name, @"(?<=[\u4e00-\u9fff])[省市]$", "");
                    }
                    return "";
                }
                var area = Place("province", "prov", "region", "country", "ip_country_code", "country_code");
                var city = Place("city");
                if (area.Length == 0) area = city;
                if (area.Length == 0) return null;
                return (area, city == area ? "" : city);
            }
            catch { return null; }
        }

        var answers = await Task.WhenAll(Providers.Select(QueryAsync)).ConfigureAwait(false);
        var valid = answers.OfType<(string Area, string City)>().ToArray();
        var area = valid.GroupBy(v => v.Area, StringComparer.OrdinalIgnoreCase).OrderByDescending(g => g.Count()).FirstOrDefault();
        if (area == null) return (null, 0);
        var city = area.Where(v => v.City.Length != 0).GroupBy(v => v.City, StringComparer.OrdinalIgnoreCase)
            .OrderByDescending(g => g.Count()).FirstOrDefault()?.Key;
        return (city == null ? area.Key : $"{area.Key} - {city}", valid.Length);
    }
}
