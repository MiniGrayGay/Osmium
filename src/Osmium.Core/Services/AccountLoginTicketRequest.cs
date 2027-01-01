namespace Osmium.Core.Services;

public static class AccountLoginTicketRequest
{
    internal const string Target = "desktop";
    internal const string Scope = "client";
    internal const string TargetScope = "client";
    internal const string Platform = "windows";

    public static bool IsValid(string? ticket, string? state) =>
        ticket is { Length: 51 } && ticket.StartsWith("lticket_", StringComparison.Ordinal) &&
        state is { Length: >= 22 and <= 128 } && IsUrlToken(ticket) && IsUrlToken(state);

    private static bool IsUrlToken(string value) =>
        value.All(c => char.IsAsciiLetterOrDigit(c) || c is '-' or '_');

    internal static Dictionary<string, object?> Create(
        string ticket,
        string state,
        string deviceId,
        string deviceName,
        string osVersion,
        string deviceSecret)
    {
        return new Dictionary<string, object?>
        {
            ["ticket"] = ticket.Trim(),
            ["state"] = state.Trim(),
            ["target"] = Target,
            ["scope"] = Scope,
            ["target_scope"] = TargetScope,
            ["platform"] = Platform,
            ["device_id"] = deviceId,
            ["device_name"] = deviceName,
            ["os_version"] = osVersion,
            ["device_secret"] = deviceSecret
        };
    }
}
