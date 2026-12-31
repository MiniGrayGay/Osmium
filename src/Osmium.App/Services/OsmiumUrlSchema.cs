namespace Osmium.App.Services;

internal enum OsmiumUrlRouteKind
{
    Account,
    Login
}

/// <summary>
/// A validated URI handed to the Windows activation router.
///
/// Ticket and state deliberately live only in memory.  The type does not expose
/// them through <see cref="object.ToString"/> so an accidental diagnostic log
/// cannot publish the one-time values.
/// </summary>
internal sealed class OsmiumUrlRoute
{
    public OsmiumUrlRouteKind Kind { get; }
    public string? Ticket { get; }
    public string? State { get; }

    private OsmiumUrlRoute(OsmiumUrlRouteKind kind, string? ticket = null, string? state = null)
    {
        Kind = kind;
        Ticket = ticket;
        State = state;
    }

    public static OsmiumUrlRoute Account() => new(OsmiumUrlRouteKind.Account);

    public static OsmiumUrlRoute Login(string ticket, string state) =>
        new(OsmiumUrlRouteKind.Login, ticket, state);

    public override string ToString() => Kind.ToString();
}

internal static class OsmiumUrlSchema
{
    internal const string Scheme = "osmium";

    private static readonly HashSet<string> ForbiddenCredentialParameters =
        new(StringComparer.OrdinalIgnoreCase)
        {
            "key", "login_key", "code", "totp", "two_fa_token", "stoken", "ltoken",
            "password", "secret", "token"
        };

    internal static bool TryGetUri(string? value, out Uri uri)
    {
        uri = null!;
        if (string.IsNullOrWhiteSpace(value) || value.Any(char.IsControl) ||
            !Uri.TryCreate(value.Trim(), UriKind.Absolute, out var parsed) ||
            !string.Equals(parsed.Scheme, Scheme, StringComparison.OrdinalIgnoreCase))
        {
            return false;
        }

        uri = parsed;
        return true;
    }

    internal static bool TryParse(Uri? uri, out OsmiumUrlRoute route)
    {
        route = null!;
        if (uri is null || !uri.IsAbsoluteUri ||
            !string.Equals(uri.Scheme, Scheme, StringComparison.OrdinalIgnoreCase) ||
            !string.IsNullOrEmpty(uri.UserInfo) || !string.IsNullOrEmpty(uri.Fragment) ||
            uri.Port != -1)
        {
            return false;
        }

        string host = uri.Host.Trim().ToLowerInvariant();
        string path = uri.AbsolutePath;
        if (path is not ("" or "/")) return false;

        if (host == "account")
        {
            // Account is intentionally a no-credential entry point.  Query
            // parameters are rejected so a future caller cannot smuggle a
            // token into a URL that currently only opens the account page.
            return string.IsNullOrEmpty(uri.Query) && SetRoute(OsmiumUrlRoute.Account(), out route);
        }

        if (host != "login" || string.IsNullOrEmpty(uri.Query)) return false;

        var parameters = ParseQuery(uri.Query);
        if (parameters is null || parameters.Count != 2 ||
            !parameters.TryGetValue("ticket", out var ticket) ||
            !parameters.TryGetValue("state", out var state) ||
            string.IsNullOrEmpty(ticket) || string.IsNullOrEmpty(state) ||
            !IsSafeValue(ticket, 2048) || !IsSafeValue(state, 256) ||
            !IsSafeState(state))
        {
            return false;
        }

        return SetRoute(OsmiumUrlRoute.Login(ticket, state), out route);
    }

    private static bool SetRoute(OsmiumUrlRoute value, out OsmiumUrlRoute route)
    {
        route = value;
        return true;
    }

    private static Dictionary<string, string>? ParseQuery(string query)
    {
        if (query.Length < 2 || query[0] != '?') return null;
        var result = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        foreach (string pair in query[1..].Split('&', StringSplitOptions.None))
        {
            int separator = pair.IndexOf('=');
            if (separator <= 0) return null;

            string encodedName = pair[..separator];
            string encodedValue = pair[(separator + 1)..];
            string? name = Decode(encodedName);
            string? value = Decode(encodedValue);
            if (string.IsNullOrEmpty(name) || value is null ||
                ForbiddenCredentialParameters.Contains(name) || result.ContainsKey(name))
            {
                return null;
            }

            if (!name.Equals("ticket", StringComparison.OrdinalIgnoreCase) &&
                !name.Equals("state", StringComparison.OrdinalIgnoreCase))
            {
                return null;
            }

            result.Add(name, value);
        }

        return result;
    }

    private static string? Decode(string value)
    {
        try
        {
            // Query values produced by the web flow are URL encoded.  '+' is
            // treated as a literal for tickets because base64url is preferred.
            return Uri.UnescapeDataString(value);
        }
        catch (UriFormatException)
        {
            return null;
        }
    }

    private static bool IsSafeValue(string value, int maxLength)
    {
        if (value.Length is 0 or > 2048 || value.Length > maxLength) return false;
        foreach (char c in value)
        {
            if (char.IsControl(c) || char.IsWhiteSpace(c) || c is '\'' or '"' or '<' or '>' ||
                c == '\u007f') return false;
        }

        return true;
    }

    private static bool IsSafeState(string state)
    {
        // State is generated as a URL-safe random value.  Enforcing this shape
        // prevents a callback URL from becoming a general-purpose data sink.
        foreach (char c in state)
        {
            if (!(char.IsAsciiLetterOrDigit(c) || c is '-' or '_' or '.' or '~')) return false;
        }

        return true;
    }
}
