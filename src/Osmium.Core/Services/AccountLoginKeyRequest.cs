namespace Osmium.Core.Services;

internal static class AccountLoginKeyRequest
{
    internal static Dictionary<string, object?> Create(
        string loginKey,
        string deviceId,
        string deviceName,
        string osVersion,
        string deviceSecret,
        string? code = null)
    {
        var payload = new Dictionary<string, object?>
        {
            ["login_key"] = loginKey.Trim(),
            ["device_id"] = deviceId,
            ["device_name"] = deviceName,
            ["os_version"] = osVersion,
            ["device_secret"] = deviceSecret
        };
        if (!string.IsNullOrWhiteSpace(code)) payload["code"] = code.Trim();
        return payload;
    }
}
