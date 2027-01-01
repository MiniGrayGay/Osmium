using System.Security.Cryptography;
using System.Text.Json;

namespace Osmium.Core.Network;

public sealed record RelayDiagnosticResult(int Index, string Name, string Region, bool Candidate,
    NetworkTestReport Report, int Expected = 0);

public sealed partial class SignalingClient
{
    private event Action<JsonElement>? RelayDiagnosticsReceived;

    private async Task<JsonElement> RequestDiagnosticPageAsync(HttpsSignalChannel socket, string scope, int offset,
        CancellationToken cancellation)
    {
        var requestId = Convert.ToHexStringLower(RandomNumberGenerator.GetBytes(16));
        var result = new TaskCompletionSource<JsonElement>(TaskCreationOptions.RunContinuationsAsynchronously);
        void Receive(JsonElement root)
        {
            if (ReferenceEquals(_ws, socket) && root.TryGetProperty("requestId", out var id) &&
                id.ValueKind == JsonValueKind.String && id.GetString() == requestId)
                result.TrySetResult(root.Clone());
        }

        RelayDiagnosticsReceived += Receive;
        try
        {
            using var timeout = CancellationTokenSource.CreateLinkedTokenSource(cancellation);
            timeout.CancelAfter(TimeSpan.FromSeconds(6));
            if (!ReferenceEquals(socket, _ws) || !IsTransportRegistered || !await SendJsonAsync(socket, new
                { type = "relay_diagnostics_request", requestId, scope, offset, transportCaps = LocalTransportCaps },
                timeout.Token).ConfigureAwait(false)) throw new IOException();
            var page = await result.Task.WaitAsync(timeout.Token).ConfigureAwait(false);
            if (!ReferenceEquals(socket, _ws) || page.GetProperty("scope").GetString() != scope ||
                page.GetProperty("offset").GetInt32() != offset) throw new InvalidDataException();
            return page;
        }
        finally
        {
            RelayDiagnosticsReceived -= Receive;
        }
    }

    public async Task<NetworkTestReport> DiagnoseRelaysAsync(bool all, IProgress<RelayDiagnosticResult> results,
        CancellationToken cancellation)
    {
        const NetworkTest test = NetworkTest.Relays;
        var socket = _ws;
        var scope = all ? "all" : "candidates";
        var context = $"Registered signaling channel, scope={scope}.\n";
        NetworkTestReport Fail(string label, string log) => new(test, NetworkVerdict.Failed, label, context + log);
        if (socket == null || !IsTransportRegistered) return Fail("Disconnected", "Signaling is not connected.");
        if (all && !IsAccountAuthenticated) return Fail("Login", "Sign in to request the global relay list.");
        int offset = 0, passed = 0, skipped = 0, partial = 0;
        var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        try
        {
            while (true)
            {
                cancellation.ThrowIfCancellationRequested();
                var page = await RequestDiagnosticPageAsync(socket, scope, offset, cancellation).ConfigureAwait(false);
                var status = page.GetProperty("status").GetString();
                if (status == "busy") return Fail("Busy", "The server rate limit was reached.");
                if (status == "login") return Fail("Login", "Account authentication is required.");
                if (status != "ok") return Fail("NoReport", "The relay directory is unavailable.");
                var nodes = page.GetProperty("nodes");
                var count = nodes.GetArrayLength();
                var next = page.GetProperty("next");
                if (count > (all ? 24 : 3) || next.ValueKind != JsonValueKind.Null &&
                    (!all || count != 24 || next.GetInt32() != offset + count || offset >= 24 * 255))
                    throw new InvalidDataException();
                var expected = offset + count + (next.ValueKind == JsonValueKind.Null ? 0 : 24);
                var queue = new List<(RelayDiagnosticResult Item, JsonElement Node)>();
                foreach (var node in nodes.EnumerateArray())
                {
                    var name = node.GetProperty("name").GetString()?.Trim() ?? "";
                    var region = node.GetProperty("region").GetString()?.Trim() ?? "";
                    if (name.Length is 0 or > 96 || region.Length > 200 || name.Any(char.IsControl) ||
                        region.Any(char.IsControl)) throw new InvalidDataException();
                    var index = seen.Count;
                    if (!seen.Add(name)) continue;
                    var candidate = node.GetProperty("candidate").GetBoolean();
                    var state = node.GetProperty("status").GetString() switch
                    {
                        "online" => "Running",
                        "offline" => "NodeOffline",
                        "paused" => "Paused",
                        "unavailable" => "Ineligible",
                        _ => throw new InvalidDataException()
                    };
                    var start = $"Relay {index + 1}, candidate={candidate.ToString().ToLowerInvariant()}.\n";
                    bool active = state == "Running";
                    var item = new RelayDiagnosticResult(index, name, region, candidate,
                        new(test, active ? NetworkVerdict.Running : NetworkVerdict.Skipped, state, start +
                            (active ? "Waiting for HTTPS probe." : $"Server state: {state}. No connection attempted.")), expected);
                    results.Report(item);
                    if (active) queue.Add((item, node));
                    else skipped++;
                }

                await Parallel.ForEachAsync(queue, new ParallelOptions { MaxDegreeOfParallelism = 4, CancellationToken = cancellation },
                    async (entry, ct) =>
                    {
                        if (!ReferenceEquals(socket, _ws) || !IsTransportRegistered || all && !IsAccountAuthenticated)
                            throw new IOException();
                        var details = new string[2];
                        var sample = entry.Item;
                        int[] values;
                        try
                        {
                            values = await MeasureRelayPathAsync(entry.Node, details, ct).ConfigureAwait(false);
                        }
                        catch (Exception) when (!ct.IsCancellationRequested)
                        {
                            values = [0, 0];
                            Array.Fill(details, "Relay probe could not start.");
                        }
                        ct.ThrowIfCancellationRequested();
                        var ok = values.Where(v => v > 0).ToArray();
                        if (ok.Length == 2) Interlocked.Increment(ref passed);
                        if (ok.Length == 1) Interlocked.Increment(ref partial);
                        int? latency = ok.Length > 0 ? (int)Math.Round(ok.Average(), MidpointRounding.AwayFromZero) : null;
                        var log = $"Relay {sample.Index + 1}, candidate={sample.Candidate.ToString().ToLowerInvariant()}.\n" +
                            $"HEAD /relay-ping\n1. {details[0]}\n2. {details[1]}";
                        var verdict = ok.Length switch { 2 => NetworkVerdict.Passed, 1 => NetworkVerdict.Partial, _ => NetworkVerdict.Failed };
                        results.Report(sample with { Report = new(test, verdict, latency.HasValue ? "Latency" : "Failed", log, latency) });
                    }).ConfigureAwait(false);
                if (next.ValueKind == JsonValueKind.Null) break;
                offset += count;
            }
        }
        catch (OperationCanceledException) when (!cancellation.IsCancellationRequested)
        {
            return Fail("Timeout", "The server did not answer the diagnostic request within 6 s.");
        }
        catch (Exception) when (!cancellation.IsCancellationRequested)
        {
            return Fail("NoReport", "The relay list was incomplete or the signaling channel changed.");
        }

        var tested = seen.Count - skipped;
        var reachable = passed + partial;
        var summary = context + $"Listed={seen.Count}, tested={tested}, verified={passed}, intermittent={partial}, " +
            $"failed={tested - reachable}, skipped={skipped}. No routing data submitted.";
        if (tested == 0) return new(test, NetworkVerdict.Skipped, "NoNodes", summary);
        return new(test, passed == tested ? NetworkVerdict.Passed :
            reachable > 0 ? NetworkVerdict.Partial : NetworkVerdict.Failed, "Reachable", summary, reachable, tested);
    }
}
