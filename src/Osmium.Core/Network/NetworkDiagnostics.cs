using System.Diagnostics;
using System.Net;
using System.Net.Sockets;
using System.Text.Json;
using DnsClient;
using NetworkInformation = Windows.Networking.Connectivity.NetworkInformation;
using NetworkInterface = System.Net.NetworkInformation.NetworkInterface;

namespace Osmium.Core.Network;

public enum NetworkTest { Access, Signal, Dns, Security, MainlandLatency, InternationalLatency, MainlandHealth, InternationalHealth, Relays }
public enum NetworkVerdict { Running, Passed, Partial, Failed, Skipped }

public sealed record NetworkTestReport(NetworkTest Test, NetworkVerdict Verdict, string Label, string Log, int? Value = null, int? Total = null)
{
    public EdgeMetrics? Edge { get; init; }
    public bool IsProblem => Verdict is NetworkVerdict.Failed or NetworkVerdict.Partial;
}

public static partial class ServerProbe
{
    private sealed record ProbeSample(int Elapsed, int? Status, bool? Healthy, int? Code, ServerFailure? Failure)
    {
        internal string Describe()
        {
            var status = Status.HasValue ? $" HTTP {Status}" : "";
            var service = Healthy.HasValue ? $" ok={Healthy.Value.ToString().ToLowerInvariant()} code={Code}" : "";
            var outcome = Failure.HasValue ? Failure is ServerFailure.Cert or ServerFailure.HostMismatch
                ? $"certificate verification failed (-5, {Failure})" : $"failed ({Failure})" : "completed";
            return $"{outcome} in {Elapsed} ms{status}{service}";
        }
    }

    public static async Task RunDiagnosticsAsync(IProgress<NetworkTestReport> progress, CancellationToken token)
    {
        using var budget = CancellationTokenSource.CreateLinkedTokenSource(token);
        budget.CancelAfter(TimeSpan.FromSeconds(16));
        var ct = budget.Token;
        var started = Stopwatch.StartNew();

        void Publish(NetworkTestReport report)
        {
            if (token.IsCancellationRequested) return;
            progress.Report(report with { Log = $"[+{started.ElapsedMilliseconds} ms] {report.Test}\n{report.Log}" });
        }

        async Task DeviceAsync()
        {
            try
            {
                var (access, signal) = await Task.Run(ReadDeviceNetwork, ct).WaitAsync(ct).ConfigureAwait(false);
                Publish(access);
                Publish(signal);
            }
            catch
            {
                Publish(new(NetworkTest.Access, NetworkVerdict.Skipped, "Unknown", "Network interface state unavailable."));
                Publish(new(NetworkTest.Signal, NetworkVerdict.Skipped, "Unknown", "No signal data from the operating system."));
            }
        }

        async Task ResolveAsync()
        {
            try
            {
                var report = await Task.Run(() => DiagnoseDnsAsync(ct), ct).WaitAsync(ct).ConfigureAwait(false);
                Publish(report);
            }
            catch
            {
                Publish(new(NetworkTest.Dns, NetworkVerdict.Failed, "Failed", "DNS lookup did not finish within the time limit."));
            }
        }

        async Task<ProbeSample[]> LatencyAsync(string origin, NetworkTest item)
        {
            var edgeTask = MeasureEdgeAsync(origin, ct);
            var samples = await MeasureRouteAsync(origin, ct).ConfigureAwait(false);
            var edge = await edgeTask.ConfigureAwait(false);
            var valid = samples.Where(sample => sample.Failure == null).Select(sample => sample.Elapsed).Order().ToArray();
            var log = new List<string> { $"GET {origin}/api/network/region - HTTPS, no cache, unique challenge per request" };
            log.AddRange(samples.Select((sample, index) => $"Request {index + 1}: {sample.Describe()}"));
            var failure = samples.Select(sample => sample.Failure).FirstOrDefault(f => f is ServerFailure.Cert or ServerFailure.HostMismatch);
            int? latency = valid.Length switch
            {
                0 => null,
                2 => (valid[0] + valid[1]) / 2,
                _ => valid[valid.Length / 2]
            };
            if (latency.HasValue) log.Add($"Responses: {valid.Length}/3, median: {latency} ms, range: {valid[0]}-{valid[^1]} ms.");
            var verdict = failure.HasValue || valid.Length == 0 ? NetworkVerdict.Failed :
                valid.Length == 3 ? NetworkVerdict.Passed : NetworkVerdict.Partial;
            log.Add(edge.Describe());
            Publish(new(item, verdict, failure.HasValue ? "Certificate" : latency.HasValue ? "Latency" : "Failed",
                string.Join("\n", log), latency) { Edge = edge });
            return samples;
        }

        async Task AvailabilityAsync(string origin, NetworkTest item)
        {
            var sample = await ReadServiceHealthAsync(origin, ct).ConfigureAwait(false);
            var state = sample.Healthy;
            var label = sample.Failure is ServerFailure.Cert or ServerFailure.HostMismatch
                ? "Certificate" : state == null ? "NoReport" : state.Value ? "Available" : "Unavailable";
            Publish(new(item, state == true ? NetworkVerdict.Passed : NetworkVerdict.Failed, label,
                $"GET {origin}/health\n{sample.Describe()}\nServer report: " +
                (state == null ? "not received." : state.Value ? "available." : "unavailable.")));
        }

        var device = DeviceAsync();
        var dns = ResolveAsync();
        var optimized = LatencyAsync(OfficialServers.Optimized, NetworkTest.MainlandLatency);
        var international = LatencyAsync(OfficialServers.International, NetworkTest.InternationalLatency);
        var domesticStatus = AvailabilityAsync(OfficialServers.Optimized, NetworkTest.MainlandHealth);
        var overseasStatus = AvailabilityAsync(OfficialServers.International, NetworkTest.InternationalHealth);
        var routes = await Task.WhenAll(optimized, international).ConfigureAwait(false);
        var confirmed = routes.Count(samples => samples.Any(sample => sample.Failure == null) &&
            samples.All(sample => sample.Failure is not (ServerFailure.Cert or ServerFailure.HostMismatch or ServerFailure.Verify)));
        var certificate = routes.Any(samples => samples.Any(sample => sample.Failure is ServerFailure.Cert or ServerFailure.HostMismatch));
        var security = string.Join("\n", routes.Select((samples, index) =>
            $"{(index == 0 ? OfficialServers.Optimized : OfficialServers.International)}\n" +
            $"TLS certificate, hostname, origin and challenge: {samples.Count(sample => sample.Failure == null)}/{samples.Length} verified." +
            (samples.Any(sample => sample.Failure.HasValue)
                ? $" Last error: {samples.Last(sample => sample.Failure.HasValue).Describe()}." : "")));
        Publish(new(NetworkTest.Security, confirmed == 2 ? NetworkVerdict.Passed :
            confirmed == 0 || certificate ? NetworkVerdict.Failed : NetworkVerdict.Partial,
            certificate ? "Certificate" : confirmed == 2 ? "Passed" : confirmed == 0 ? "Failed" : "Partial", security));
        await Task.WhenAll(device, dns, domesticStatus, overseasStatus).ConfigureAwait(false);
    }

    private static (NetworkTestReport Access, NetworkTestReport Signal) ReadDeviceNetwork()
    {
        bool connected = NetworkInterface.GetIsNetworkAvailable();
        string transport = "unknown";
        byte? bars = null;
        try
        {
            var profile = NetworkInformation.GetInternetConnectionProfile();
            if (profile != null)
            {
                transport = profile.IsWlanConnectionProfile ? "Wi-Fi" : profile.IsWwanConnectionProfile ? "cellular" :
                    profile.NetworkAdapter?.IanaInterfaceType == 6 ? "Ethernet" : "other";
                if (profile.IsWlanConnectionProfile || profile.IsWwanConnectionProfile) bars = profile.GetSignalBars();
            }
        }
        catch (Exception) { }
        var access = new NetworkTestReport(NetworkTest.Access, connected ? NetworkVerdict.Passed : NetworkVerdict.Failed,
            connected ? "Connected" : "Offline", $"Network interface: {(connected ? "up" : "down")}. Transport: {transport}.");
        var signal = bars.HasValue && bars.Value <= 5
            ? new NetworkTestReport(NetworkTest.Signal, bars.Value <= 1 ? NetworkVerdict.Partial : NetworkVerdict.Passed,
                "Bars", $"{transport} signal: {bars.Value}/5 bars (OS report).", bars.Value)
            : new NetworkTestReport(NetworkTest.Signal, NetworkVerdict.Skipped, transport == "Ethernet" ? "Wired" : "Unknown",
                $"Transport: {transport}. No radio measurement supplied by Windows.");
        return (access, signal);
    }

    private static async Task<NetworkTestReport> DiagnoseDnsAsync(CancellationToken token)
    {
        using var budget = CancellationTokenSource.CreateLinkedTokenSource(token);
        budget.CancelAfter(TimeSpan.FromSeconds(5));
        var ct = budget.Token;
        LookupClient? resolver = null;
        try
        {
            var servers = NameServer.ResolveNameServers(skipIPv6SiteLocal: true, fallbackToGooglePublicDns: false)
                .Where(server => IPAddress.TryParse(server.Address, out var address) &&
                    (IPAddress.IsLoopback(address) || address.IsIPv6UniqueLocal ||
                    address.AddressFamily == AddressFamily.InterNetwork && address.GetAddressBytes() is
                        [10, ..] or [192, 168, ..] or [172, >= 16 and <= 31, ..]))
                .Take(2).ToArray();
            if (servers.Length > 0)
                resolver = new LookupClient(new LookupClientOptions(servers)
                {
                    Retries = 0, UseCache = false, Timeout = TimeSpan.FromSeconds(2), ThrowDnsErrors = false
                });
        }
        catch (Exception) { }

        async Task<string> QueryAsync(string host, QueryType type)
        {
            if (resolver == null) return "";
            try
            {
                var answer = await resolver.QueryAsync(host + ".", type, QueryClass.IN, ct).WaitAsync(ct).ConfigureAwait(false);
                var count = answer.Answers.Count(record => (int)record.RecordType == (int)type);
                return $"{type}: {answer.Header.ResponseCode}, records={count}";
            }
            catch (Exception)
            {
                return $"{type}: no reply from local resolver";
            }
        }

        async Task<(bool Ok, string Log)> ResolveAsync(string origin)
        {
            var host = new Uri(origin).Host;
            var records = Task.WhenAll(QueryAsync(host, QueryType.A), QueryAsync(host, QueryType.AAAA));
            var watch = Stopwatch.StartNew();
            string result;
            var resolved = false;
            try
            {
                var addresses = await Dns.GetHostAddressesAsync(host, ct).WaitAsync(ct).ConfigureAwait(false);
                var v4 = addresses.Count(a => a.AddressFamily == AddressFamily.InterNetwork);
                var v6 = addresses.Count(a => a.AddressFamily == AddressFamily.InterNetworkV6);
                resolved = v4 + v6 > 0;
                result = $"IPv4={v4}, IPv6={v6}";
            }
            catch (Exception ex)
            {
                result = ex is SocketException socket ? socket.SocketErrorCode.ToString() : "lookup failed or timed out";
            }
            var log = $"{host} - system resolver: {result} in {watch.ElapsedMilliseconds} ms.";
            var detail = await records.ConfigureAwait(false);
            if (resolver != null) log += "\nLocal DNS check: " + string.Join(", ", detail) + ".";
            return (resolved, log);
        }

        var results = await Task.WhenAll(ResolveAsync(OfficialServers.Optimized),
            ResolveAsync(OfficialServers.International)).ConfigureAwait(false);
        var verdict = results.Count(result => result.Ok) switch
        {
            2 => NetworkVerdict.Passed,
            1 => NetworkVerdict.Partial,
            _ => NetworkVerdict.Failed
        };
        return new(NetworkTest.Dns, verdict, verdict.ToString(), string.Join("\n", results.Select(result => result.Log)));
    }

    private static async Task<ProbeSample[]> MeasureRouteAsync(string origin, CancellationToken ct)
    {
        var samples = new List<ProbeSample>(3);
        var measurement = new Measurement();
        using var client = Client(measurement, diagnostic: true);
        for (var i = 0; i < 3; i++)
        {
            var watch = Stopwatch.StartNew();
            int? status = null;
            try
            {
                await RegionAsync(client, origin, ct, value => status = value).ConfigureAwait(false);
                samples.Add(new((int)Math.Max(1, watch.ElapsedMilliseconds), status, null, null, null));
            }
            catch (Exception error)
            {
                var failure = Classify(error, measurement);
                samples.Add(new((int)watch.ElapsedMilliseconds, status, null, null, failure));
                if (ct.IsCancellationRequested || failure is not (ServerFailure.Timeout or ServerFailure.Network)) break;
            }
        }
        return samples.ToArray();
    }

    private static async Task<ProbeSample> ReadServiceHealthAsync(string origin, CancellationToken ct)
    {
        var measurement = new Measurement();
        var watch = Stopwatch.StartNew();
        int? status = null;
        try
        {
            using var client = Client(measurement, diagnostic: true);
            var data = await ReadAsync(client, origin + "/health", ct, status: value => status = value,
                acceptUnavailable: true).ConfigureAwait(false);
            if (!data.TryGetProperty("ok", out var ok) || ok.ValueKind is not (JsonValueKind.True or JsonValueKind.False) ||
                !data.TryGetProperty("code", out var code) || !code.TryGetInt32(out var value) ||
                ok.GetBoolean() && (status != 200 || value != 0))
                throw new CheckError(ServerFailure.Invalid);
            return new((int)Math.Max(1, watch.ElapsedMilliseconds), status, ok.GetBoolean(), value, null);
        }
        catch (Exception error)
        {
            return new((int)watch.ElapsedMilliseconds, status, null, null, Classify(error, measurement));
        }
    }
}
