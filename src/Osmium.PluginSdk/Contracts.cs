using System.Text.Json;
using System.Text.Json.Serialization;

namespace Osmium.PluginSdk;

public interface IOsmiumPlugin
{
    PluginReply Handle(PluginEvent input);
}

public static class PluginProtocol
{
    public const int Version = 1;
    public const int MaxFrame = 128 * 1024;
    public static readonly JsonSerializerOptions Json = new(JsonSerializerDefaults.Web)
    {
        AllowDuplicateProperties = false,
        PropertyNameCaseInsensitive = false,
        NumberHandling = JsonNumberHandling.Strict,
        UnmappedMemberHandling = JsonUnmappedMemberHandling.Disallow,
        DefaultIgnoreCondition = JsonIgnoreCondition.WhenWritingNull,
        MaxDepth = 12
    };
}

public sealed record PluginEvent(string Kind)
{
    public string Locale { get; init; } = "en-US";
    public string? Command { get; init; }
    public string? Session { get; init; }
    public SessionSample? Stats { get; init; }
    public DeviceSummary? Device { get; init; }
    public string[]? Apps { get; init; }
    public string? Clipboard { get; init; }
    public Dictionary<string, string>? Settings { get; init; }
    public NetworkReply? Network { get; init; }
}

public sealed record SessionSample(uint LatencyMs, double Mbps, double LossPercent, int Route);
public sealed record DeviceSummary(string Name, bool Online, string? Note);
public sealed record NetworkRequest(string Endpoint, string? Body = null);
public sealed record NetworkReply(string Endpoint, int Status, string? Content);

public sealed record PluginReply
{
    public string? Text { get; init; }
    public string? Overlay { get; init; }
    public int? BitrateKbps { get; init; }
    public string? DeviceNote { get; init; }
    public string? Clipboard { get; init; }
    public int[]? Order { get; init; }
    public NetworkRequest? Request { get; init; }
}
