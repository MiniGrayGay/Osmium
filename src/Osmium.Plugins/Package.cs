using System.IO.Compression;
using System.Security.Cryptography;
using System.Text.Json;
using System.Text.RegularExpressions;
using Osmium.PluginSdk;

namespace Osmium.Plugins;

public sealed partial class Package
{
    public const int MaxBytes = 16 * 1024 * 1024;
    internal int Size => _bytes.Length;
    public PluginManifest Manifest { get; }
    public string Digest { get; }
    private readonly byte[] _bytes;

    [GeneratedRegex(@"\A[a-z][a-z0-9]*(?:[.-][a-z0-9]+)*\z", RegexOptions.CultureInvariant)]
    private static partial Regex Identifier();

    [GeneratedRegex(@"\A[A-Za-z0-9_-]+(?:\.[A-Za-z0-9_-]+)*\.dll\z", RegexOptions.CultureInvariant)]
    private static partial Regex Library();

    internal static void Require(bool value)
    {
        if (!value) throw new InvalidDataException();
    }

    private static bool Id(string? value) => value is { Length: > 0 and <= 80 } && Identifier().IsMatch(value);
    internal static bool Display(string? value, int size) => value is not null && value.Length <= size &&
        !value.Any(c => char.IsControl(c) || c is >= '\u202a' and <= '\u202e' or >= '\u2066' and <= '\u2069');
    private static bool Title(string? value) => !string.IsNullOrWhiteSpace(value) && Display(value, 80);

    public static Package Open(string path)
    {
        using var file = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read);
        Require(file.Length is > 0 and <= MaxBytes);
        byte[] bytes = new byte[(int)file.Length];
        file.ReadExactly(bytes);
        return new Package(bytes);
    }

    public static Package Read(ReadOnlySpan<byte> data)
    {
        Require(data.Length is > 0 and <= MaxBytes);
        return new Package(data.ToArray());
    }

    internal static Package ReadPackageCopy(Package package) => new(package._bytes);

    private Package(byte[] bytes)
    {
        _bytes = bytes;
        Digest = Convert.ToHexStringLower(SHA256.HashData(bytes));
        using var archive = new ZipArchive(new MemoryStream(bytes, false));
        Require(archive.Entries.Count is >= 1 and <= 32);
        var names = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        long total = 0;
        foreach (var file in archive.Entries)
        {
            string name = file.FullName;
            Require(name.Length <= 100 && names.Add(name) && (name is "manifest.json" or "plugin.wasm" || Library().IsMatch(name)));
            Require(!Regex.IsMatch(name, @"^(CON|PRN|AUX|NUL|COM\d|LPT\d)\.", RegexOptions.IgnoreCase | RegexOptions.CultureInvariant));
            Require(((file.ExternalAttributes >> 16) & 0xf000) is 0 or 0x8000 && (file.ExternalAttributes & 0x410) == 0);
            Require(!file.IsEncrypted && file.Length is > 0 and <= MaxBytes);
            Require((total += file.Length) <= 32 * 1024 * 1024);
        }
        var manifest = archive.GetEntry("manifest.json") ?? throw new InvalidDataException();
        Require(manifest.Length <= 64 * 1024);
        Manifest = JsonSerializer.Deserialize<PluginManifest>(ReadEntry(manifest), PluginProtocol.Json)
            ?? throw new InvalidDataException();
        Validate(Manifest);
        Require(Manifest.Entry switch
        {
            "none" => names.Count == 1,
            "plugin.wasm" => names.Count == 2 && archive.GetEntry("plugin.wasm") != null,
            "plugin.dll" => !names.Contains("plugin.wasm") && archive.GetEntry("plugin.dll") != null,
            _ => false
        });
    }

    private static byte[] ReadEntry(ZipArchiveEntry file)
    {
        var data = new byte[checked((int)file.Length)];
        using var stream = file.Open();
        stream.ReadExactly(data);
        Require(stream.ReadByte() == -1);
        return data;
    }

    internal void WriteTo(Stream destination) => destination.Write(_bytes);

    internal void Materialize(string directory)
    {
        using var archive = new ZipArchive(new MemoryStream(_bytes, false));
        foreach (var file in archive.Entries)
        {
            if (file.FullName == "manifest.json") continue;
            byte[] bytes = ReadEntry(file);
            using var output = new FileStream(Path.Combine(directory, file.FullName), FileMode.CreateNew, FileAccess.Write, FileShare.None);
            output.Write(bytes);
        }
    }

    public static bool ValidValue(PluginSetting setting, string? value) => setting.Type switch
    {
        "toggle" => value is "true" or "false",
        "choice" => value != null && setting.Choices?.Contains(value) == true,
        "text" => Display(value, 160),
        "slider" => int.TryParse(value, System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture,
            out int number) && number is >= 0 and <= 100,
        _ => false
    };

    private static void Validate(PluginManifest m)
    {
        Require(m.Api == PluginProtocol.Version && Id(m.Id) && Title(m.Name) && Display(m.Author, 80) && Display(m.Description, 400));
        Require(m.Version is { Length: <= 40 } && Version.TryParse(m.Version, out var version) && version.ToString() == m.Version);
        if (m.Commands == null || m.Settings == null || m.Endpoints == null || m.Permissions == null || m.Locales == null)
            throw new InvalidDataException();
        Require(m.Permissions.Length <= Capability.All.Count && m.Permissions.All(Capability.All.Contains) &&
            m.Permissions.Distinct().Count() == m.Permissions.Length);
        Require(m.Commands.Length <= 12 && m.Settings.Length <= 16 && m.Endpoints.Length <= 8 && m.Locales.Count <= 32);
        Require(m.Replaces switch
        {
            null => true,
            Capability.Launcher => m.Entry != "none" && m.Permissions.Contains(Capability.Launcher),
            Capability.Panel => m.Entry != "none" && m.Permissions.Contains(Capability.Panel) &&
                m.Permissions.Contains(Capability.Stats) && m.Permissions.Contains(Capability.Osd),
            _ => false
        });
        var keys = new HashSet<string>();
        foreach (var cmd in m.Commands)
        {
            Require(cmd != null && Id(cmd.Id) && keys.Add(cmd.Id) && Title(cmd.Label) && cmd.Surface is "page" or "device" or "session");
            if (cmd!.Result != null) CheckReply(cmd.Result);
        }
        foreach (var field in m.Settings)
        {
            Require(field != null && Id(field.Id) && keys.Add(field.Id) && Title(field.Label) && ValidValue(field, field.Default));
            Require(field!.Type == "choice" ? field.Choices is { Length: > 0 and <= 12 } && field.Choices.All(Title) &&
                field.Choices.Distinct().Count() == field.Choices.Length : field.Choices == null);
        }
        foreach (var endpoint in m.Endpoints)
        {
            Require(endpoint != null && Id(endpoint.Id) && keys.Add(endpoint.Id) && endpoint.Method is "GET" or "POST");
            Require(m.Permissions.Contains(Capability.Network(endpoint!.Scope)));
            Require(endpoint.Method != "POST" || m.Permissions.Contains(Capability.Export));
            NetworkBroker.Validate(endpoint);
        }
        foreach (var (language, strings) in m.Locales)
            Require(Title(language) && strings is { Count: <= 96 } && strings.All(x => Display(x.Key, 400) && !string.IsNullOrWhiteSpace(x.Value) && Display(x.Value, 400)));
    }

    private static bool ReadableText(string text, int limit) => text.Length <= limit &&
        Display(text.Replace("\r", "").Replace("\n", "").Replace("\t", ""), limit);

    internal static void CheckReply(PluginReply reply)
    {
        Require((reply.Text == null || ReadableText(reply.Text, 2048)) &&
                (reply.Overlay == null || Display(reply.Overlay, 100)) &&
                (reply.DeviceNote == null || Display(reply.DeviceNote, 160)) &&
                (reply.Clipboard == null || ReadableText(reply.Clipboard, 4096)) &&
                reply.Order is null or { Length: <= 256 } &&
                (reply.Request == null || Id(reply.Request.Endpoint) && reply.Request.Body is null or { Length: <= 16384 }));
    }
}
