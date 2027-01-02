namespace Osmium.PluginSdk;

public sealed record PluginManifest
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public required string Version { get; init; }
    public required int Api { get; init; }
    public string Entry { get; init; } = "none";
    public string Author { get; init; } = "";
    public string Description { get; init; } = "";
    public string? Github { get; init; }
    public string? Sponsor { get; init; }
    public string[] Permissions { get; init; } = [];
    public PluginCommand[] Commands { get; init; } = [];
    public PluginSetting[] Settings { get; init; } = [];
    public PluginEndpoint[] Endpoints { get; init; } = [];
    public string? Replaces { get; init; }
    public Dictionary<string, Dictionary<string, string>> Locales { get; init; } = [];
    public string Label(string language, string value) =>
        Locales.GetValueOrDefault(language)?.GetValueOrDefault(value) ?? value;
}

public sealed record PluginCommand(string Id, string Label, string Surface, PluginReply? Result = null);
public sealed record PluginSetting(string Id, string Label, string Type, string Default, string[]? Choices = null);
public sealed record PluginEndpoint(string Id, string Url, string Method = "GET", string Scope = "public");

public static class Capability
{
    public const string Device = "device.read";
    public const string Note = "device.note";
    public const string Session = "session.events";
    public const string Stats = "session.stats";
    public const string Osd = "session.osd";
    public const string Panel = "session.panel";
    public const string Quality = "session.bitrate";
    public const string Launcher = "launcher.order";
    public const string Paste = "clipboard.read";
    public const string Copy = "clipboard.write";
    public const string Export = "network.send";
    public const string Background = "network.background";
    public const string Internet = "network.https";
    public const string Lan = "network.lan";
    public const string Local = "network.loopback";
    public static IReadOnlyList<string> All { get; } = Array.AsReadOnly(new[]
    {
        Device, Note, Session, Stats, Osd, Panel, Quality, Launcher, Paste, Copy, Internet, Lan, Local, Export, Background
    });

    public static string Network(string scope) => scope switch
    {
        "public" => Internet,
        "lan" => Lan,
        "loopback" => Local,
        _ => throw new InvalidDataException()
    };
}
