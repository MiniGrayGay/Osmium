using System.Diagnostics;
using System.Net;
using System.Net.NetworkInformation;
using System.Net.Sockets;
using System.Security.Cryptography;
using System.Text.Json;
using System.Text.RegularExpressions;

namespace Osmium.Core.Network;

public sealed record EdgeMetrics(IReadOnlyList<int> Tcp, IReadOnlyList<int> Icmp, string? Region,
    int Locations = 0, bool Indirect = false)
{
    internal static readonly EdgeMetrics Empty = new([], [], null);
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
        if (Indirect) return "CDN peer unavailable on this proxy or non-public route. TCPing and ICMP skipped.";
        static string Times(IReadOnlyList<int> samples) => samples.Count == 0
            ? "unavailable" : string.Join(", ", samples) + " ms";
        return $"TCPing (443): {Times(Tcp)}\nPing (ICMP echo): {Times(Icmp)}\nCDN region: {Locations} matching address reports.";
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
        using var budget = CancellationTokenSource.CreateLinkedTokenSource(ct);
        budget.CancelAfter(TimeSpan.FromSeconds(4));
        try
        {
            var uri = new Uri(origin);
            if (!LocalProxyPolicy.Instance.IsBypassed(uri)) return EdgeMetrics.Empty with { Indirect = true };
            IPAddress? peer = null;
            using var client = Client(new Measurement(), connect: async (context, token) =>
            {
                var endpoint = context.DnsEndPoint;
                if (endpoint.Port != 443 || !string.Equals(uri.Host, endpoint.Host, StringComparison.OrdinalIgnoreCase))
                    throw new CheckError(ServerFailure.Network);
                var socket = new Socket(SocketType.Stream, ProtocolType.Tcp) { NoDelay = true };
                try
                {
                    await socket.ConnectAsync(endpoint, token).ConfigureAwait(false);
                    peer = (socket.RemoteEndPoint as IPEndPoint)?.Address;
                    return new NetworkStream(socket, ownsSocket: true);
                }
                catch
                {
                    socket.Dispose();
                    throw;
                }
            });
            var nonce = Convert.ToHexStringLower(RandomNumberGenerator.GetBytes(16));
            var json = await ReadAsync(client, origin + "/api/network/ping?probe=" + nonce, budget.Token).ConfigureAwait(false);
            if (json.GetProperty("ok").ValueKind != JsonValueKind.True || json.GetProperty("code").GetInt32() != 0 ||
                !json.TryGetProperty("data", out var data) || Field(data, "probe") != nonce || Field(data, "origin") != origin ||
                peer == null) return EdgeMetrics.Empty;
            var address = peer.IsIPv4MappedToIPv6 ? peer.MapToIPv4() : peer;
            if (!PublicPeer(address)) return EdgeMetrics.Empty with { Indirect = true };
            using var window = CancellationTokenSource.CreateLinkedTokenSource(budget.Token);
            window.CancelAfter(TimeSpan.FromMilliseconds(2200));
            var tcp = CollectAsync(address, false, window.Token);
            var ping = CollectAsync(address, true, window.Token);
            var location = EdgeLocationAsync(address, window.Token);
            await Task.WhenAll(tcp, ping, location).ConfigureAwait(false);
            var (name, count) = await location.ConfigureAwait(false);
            return new(await tcp.ConfigureAwait(false), await ping.ConfigureAwait(false), name, count);
        }
        catch (Exception)
        {
            return EdgeMetrics.Empty;
        }
    }

    private static async Task<List<int>> CollectAsync(IPAddress peer, bool icmp, CancellationToken ct)
    {
        var samples = new List<int>(3);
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
                    if (reply.Status == IPStatus.Success && peer.Equals(reply.Address))
                        samples.Add((int)Math.Max(1L, reply.RoundtripTime));
                }
                else
                {
                    using var socket = new Socket(peer.AddressFamily, SocketType.Stream, ProtocolType.Tcp);
                    var start = Stopwatch.GetTimestamp();
                    await socket.ConnectAsync(peer, 443, attempt.Token).ConfigureAwait(false);
                    samples.Add(Math.Max(1, (int)Math.Round(Stopwatch.GetElapsedTime(start).TotalMilliseconds)));
                }
            }
            catch (OperationCanceledException) { }
            catch (SocketException) { }
            catch (Exception) { break; }
        }
        return samples;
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
