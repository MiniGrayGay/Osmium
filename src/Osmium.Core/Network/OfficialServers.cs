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

    public static bool IsAllowedOrigin(Uri uri)
    {
        if (!uri.IsAbsoluteUri || uri.Scheme is not ("http" or "https") || uri.UserInfo.Length != 0 ||
            uri.Host.Length == 0 || uri.Port is < 1 or > 65535) return false;
        var host = uri.IdnHost.TrimEnd('.');
        bool reserved = host.Equals("api.osmium.org.cn", StringComparison.OrdinalIgnoreCase) ||
                        host.Equals("api.osmiumremote.org", StringComparison.OrdinalIgnoreCase);
        return !reserved || uri.Scheme == Uri.UriSchemeHttps && uri.IsDefaultPort &&
            host.Equals(uri.IdnHost, StringComparison.OrdinalIgnoreCase);
    }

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
        if (!text.StartsWith("https://", StringComparison.OrdinalIgnoreCase) &&
            !text.StartsWith("http://", StringComparison.OrdinalIgnoreCase)) return false;
        if (text.EndsWith('/')) text = text[..^1];
        int start = text.IndexOf("://", StringComparison.Ordinal) + 3;
        if (text.Length <= start || text.EndsWith(':') || text.IndexOf('/', start) >= 0) return false;
        if (!Uri.TryCreate(text, UriKind.Absolute, out var uri) ||
            !IsAllowedOrigin(uri) ||
            uri.AbsolutePath != "/")
            return false;
        normalized = new UriBuilder(uri) { Host = uri.IdnHost }.Uri.GetLeftPart(UriPartial.Authority);
        return true;
    }
}
