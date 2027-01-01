namespace Osmium.Core.Network;

public static class OfficialServers
{
    public const string Optimized = "https://api.osmium.org.cn";
    public const string International = "https://api.osmiumremote.org";

    public static string? Official(string? address)
    {
        var value = address?.Trim();
        if (string.IsNullOrEmpty(value)) return null;
        if (value.EndsWith('/')) value = value[..^1];
        if (value.EndsWith(":443", StringComparison.Ordinal)) value = value[..^4];
        if (string.Equals(value, Optimized, StringComparison.OrdinalIgnoreCase)) return Optimized;
        if (string.Equals(value, International, StringComparison.OrdinalIgnoreCase)) return International;
        return null;
    }

    public static bool IsOfficial(string? address) => Official(address) != null;

    public static string AccountOrigin(string address) =>
        IsOfficial(address) ? Optimized + "/" : address;

    public static bool TryNormalize(string? address, out string normalized)
    {
        normalized = string.Empty;
        if (string.IsNullOrWhiteSpace(address)) return false;
        string text = address.Trim();
        if (text.Length > 256 || text.Any(c => char.IsWhiteSpace(c) || char.IsControl(c)) ||
            text.IndexOfAny(['@', '\\', '?', '#', '%']) >= 0) return false;
        if (!text.Contains("://", StringComparison.Ordinal)) text = "https://" + text;
        if (!text.StartsWith("https://", StringComparison.OrdinalIgnoreCase)) return false;
        if (text.EndsWith('/')) text = text[..^1];
        if (text.Length <= 8 || text.EndsWith(':') || text.IndexOf('/', 8) >= 0) return false;
        if (!Uri.TryCreate(text, UriKind.Absolute, out var uri) ||
            !string.Equals(uri.Scheme, Uri.UriSchemeHttps, StringComparison.OrdinalIgnoreCase) ||
            uri.Port is < 1 or > 65535 || string.IsNullOrEmpty(uri.Host) || uri.UserInfo.Length != 0 ||
            uri.AbsolutePath != "/")
            return false;
        normalized = uri.GetLeftPart(UriPartial.Authority);
        return true;
    }
}
