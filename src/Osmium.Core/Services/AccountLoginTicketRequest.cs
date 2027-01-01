namespace Osmium.Core.Services;

internal static class AccountLoginTicketRequest
{
    internal const string Target = "desktop";
    internal const string Scope = "client";
    internal const string TargetScope = "client";
    internal const string Platform = "windows";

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
