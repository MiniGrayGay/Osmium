using System.Net;
using System.Text.Json;
using System.Text.RegularExpressions;

namespace Osmium.Plugins;

public sealed partial class PluginCatalog : IPluginCatalog
{
    public const string Origin = "https://feedback.osmium.org.cn";
    private const string Base = Origin + "/feedback/plugins/";
    private static readonly HttpClient Client = new(new HttpClientHandler
    {
        AllowAutoRedirect = false, UseCookies = false, UseDefaultCredentials = false,
        AutomaticDecompression = DecompressionMethods.None
    }) { Timeout = TimeSpan.FromSeconds(30) };

    [GeneratedRegex(@"\A[a-z][a-z0-9]*(?:[.-][a-z0-9]+)*\z")]
    private static partial Regex Identifier();

    public static bool IsId(string? id) => id is { Length: > 0 and <= 80 } && Identifier().IsMatch(id);

    private static bool IsDigest(string? value) =>
        value is { Length: 64 } && value.All(c => char.IsAsciiDigit(c) || c is >= 'a' and <= 'f');

    private static async Task<byte[]> ReadAsync(string suffix, int limit, bool binary, CancellationToken token)
    {
        using var timeout = CancellationTokenSource.CreateLinkedTokenSource(token);
        timeout.CancelAfter(TimeSpan.FromSeconds(45));
        using var response = await Client.GetAsync(Base + suffix, HttpCompletionOption.ResponseHeadersRead, timeout.Token).ConfigureAwait(false);
        if (!binary && response.StatusCode == HttpStatusCode.NotFound) return [];
        response.EnsureSuccessStatusCode();
        Package.Require(response.StatusCode == HttpStatusCode.OK && response.Content.Headers.ContentLength is not < 1 &&
            !(response.Content.Headers.ContentLength > limit) && response.Content.Headers.ContentType?.MediaType ==
            (binary ? "application/octet-stream" : "application/json"));
        using var stream = await response.Content.ReadAsStreamAsync(timeout.Token).ConfigureAwait(false);
        using var result = new MemoryStream();
        var buffer = new byte[32768];
        while (true)
        {
            int n = await stream.ReadAsync(buffer, timeout.Token).ConfigureAwait(false);
            if (n == 0) break;
            Package.Require(result.Length + n <= limit);
            result.Write(buffer, 0, n);
        }
        Package.Require(result.Length > 0);
        return result.ToArray();
    }

    private static CatalogItem Parse(JsonElement item)
    {
        string id = item.GetProperty("id").GetString()!;
        string version = item.GetProperty("version").GetString()!;
        string hash = item.GetProperty("digest").GetString()!;
        int size = item.GetProperty("bytes").GetInt32();
        int api = item.GetProperty("api").GetInt32();
        Package.Require(IsId(id) && IsDigest(hash) && api == PluginSdk.PluginProtocol.Version &&
            item.GetProperty("state").GetString() == "live" && size is > 0 and <= Package.MaxBytes &&
            version.Length <= 40 && Version.Parse(version).ToString() == version &&
            item.GetProperty("artifact").GetInt64() > 0 && item.GetProperty("run").GetInt64() > 0 &&
            item.GetProperty("pr").GetInt32() > 0);
        return new(new(id, version, hash), item.GetProperty("name").GetString()!, item.GetProperty("author").GetString()!, api, size);
    }

    public async Task<CatalogItem?> GetAsync(string id, CancellationToken token)
    {
        Package.Require(IsId(id));
        byte[] bytes = await ReadAsync("detail/" + id, 512 * 1024, false, token).ConfigureAwait(false);
        if (bytes.Length == 0) return null;
        using var doc = JsonDocument.Parse(bytes, new JsonDocumentOptions { AllowDuplicateProperties = false, MaxDepth = 16 });
        var item = Parse(doc.RootElement);
        Package.Require(item.Identity.Id == id);
        return item;
    }

    public async Task<IReadOnlyList<CatalogItem>> SearchAsync(string query, int page, CancellationToken token)
    {
        Package.Require(query.Length <= 80 && page is > 0 and <= 10000);
        var bytes = await ReadAsync($"catalog?page={page}&q=" + Uri.EscapeDataString(query), 1024 * 1024, false, token).ConfigureAwait(false);
        using var doc = JsonDocument.Parse(bytes);
        return doc.RootElement.GetProperty("items").EnumerateArray().Select(Parse).ToArray();
    }

    public async Task<Stream> DownloadAsync(PluginIdentity identity, CancellationToken token)
    {
        var item = await GetAsync(identity.Id, token).ConfigureAwait(false);
        if (item?.Identity != identity) throw new InvalidDataException();
        using var output = new MemoryStream();
        (await FetchAsync(item, token).ConfigureAwait(false)).WriteTo(output);
        return new MemoryStream(output.ToArray(), false);
    }

    public async Task<Package> FetchAsync(CatalogItem item, CancellationToken token)
    {
        Package.Require(IsDigest(item.Identity.Sha256) && item.Bytes is > 0 and <= Package.MaxBytes);
        var bytes = await ReadAsync("file/" + item.Identity.Sha256 + "/plugin.osplugin", (int)item.Bytes, true, token).ConfigureAwait(false);
        Package.Require(bytes.Length == item.Bytes);
        return Validate(item.Identity, bytes);
    }

    public static Package Validate(PluginIdentity identity, ReadOnlySpan<byte> bytes)
    {
        Package.Require(IsDigest(identity.Sha256) && Convert.ToHexStringLower(System.Security.Cryptography.SHA256.HashData(bytes)) == identity.Sha256);
        var package = Package.Read(bytes);
        Package.Require(package.Manifest.Id == identity.Id && package.Manifest.Version == identity.Version);
        return package;
    }
}
