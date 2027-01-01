using System.Net;
using System.Text.Json;

namespace Osmium.Core.Network;

public static partial class ServerProbe
{
    private static readonly string[] EdgeResolvers = ["dns.alidns.com", "doh.pub"];

    private static async Task<IPAddress> ResolveEdgeCandidateAsync(Uri uri, CancellationToken ct)
    {
        using var lookup = CancellationTokenSource.CreateLinkedTokenSource(ct);
        lookup.CancelAfter(TimeSpan.FromMilliseconds(1600));
        var answers = await Task.WhenAll(EdgeResolvers.Select(resolver =>
            QueryEdgeAddressesAsync(resolver, uri.Host, lookup.Token))).ConfigureAwait(false);
        ct.ThrowIfCancellationRequested();
        var candidates = answers.SelectMany(batch => batch).GroupBy(ip => ip)
            .OrderByDescending(group => group.Count()).Take(2).Select(group => group.Key);

        using var verification = CancellationTokenSource.CreateLinkedTokenSource(ct);
        verification.CancelAfter(TimeSpan.FromSeconds(3));
        async Task<IPAddress?> TryCandidateAsync(IPAddress address)
        {
            try
            {
                return await VerifyEdgeAsync(uri, address, new Measurement(), verification.Token).ConfigureAwait(false);
            }
            catch (Exception) { return null; }
        }

        var pending = candidates.Select(TryCandidateAsync).ToList();
        if (pending.Count == 0) throw new CheckError(ServerFailure.Dns);
        while (pending.Count > 0)
        {
            var task = await Task.WhenAny(pending).ConfigureAwait(false);
            pending.Remove(task);
            if (await task.ConfigureAwait(false) is not { } address) continue;
            verification.Cancel();
            return address;
        }
        verification.Token.ThrowIfCancellationRequested();
        throw new CheckError(ServerFailure.Verify);
    }

    private static async Task<IPAddress[]> QueryEdgeAddressesAsync(string resolver, string host, CancellationToken ct)
    {
        try
        {
            using var client = Client(new Measurement());
            var json = await ReadAsync(client, $"https://{resolver}/resolve?name={host}&type=A", ct, provider: true)
                .ConfigureAwait(false);
            return ParseEdgeAddresses(json, host);
        }
        catch (Exception) { return []; }
    }

    internal static IPAddress[] ParseEdgeAddresses(JsonElement json, string host)
    {
        static string Name(JsonElement record, string key) => Field(record, key).TrimEnd('.');
        static bool Matches(JsonElement record, string name, int type) =>
            record.ValueKind == JsonValueKind.Object && record.TryGetProperty("type", out var kind) &&
            kind.ValueKind == JsonValueKind.Number && kind.TryGetInt32(out int code) && code == type &&
            string.Equals(Name(record, "name"), name, StringComparison.OrdinalIgnoreCase);

        if (json.ValueKind != JsonValueKind.Object || !json.TryGetProperty("Status", out var status) ||
            status.ValueKind != JsonValueKind.Number || !status.TryGetInt32(out int value) || value != 0 ||
            json.TryGetProperty("TC", out var truncated) && truncated.ValueKind == JsonValueKind.True ||
            !json.TryGetProperty("Question", out var question) ||
            !json.TryGetProperty("Answer", out var answers) || answers.ValueKind != JsonValueKind.Array ||
            answers.GetArrayLength() > 48) return [];
        if (question.ValueKind == JsonValueKind.Array && question.GetArrayLength() == 1)
            question = question[0];
        if (!Matches(question, host, 1)) return [];

        var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        while (seen.Count < 8 && seen.Add(host))
        {
            var aliases = answers.EnumerateArray().Where(r => Matches(r, host, 5))
                .Select(r => Name(r, "data")).Distinct(StringComparer.OrdinalIgnoreCase).ToArray();
            if (aliases.Length == 0)
                return answers.EnumerateArray().Where(r => Matches(r, host, 1)).Select(r => Field(r, "data"))
                    .Where(RouteIpv4Resolver.IsPublic).Select(IPAddress.Parse).Distinct().ToArray();
            if (aliases.Length != 1 || Uri.CheckHostName(aliases[0]) != UriHostNameType.Dns) break;
            host = aliases[0];
        }
        return [];
    }
}
