using Osmium.Core.Services;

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

    internal static bool TryGetUri(string? value, out Uri uri)
    {
        uri = null!;
        if (value is not { Length: > 0 and <= 256 } || !Uri.TryCreate(value, UriKind.Absolute, out var parsed) ||
            !TryParse(parsed, out _)) return false;
        uri = parsed;
        return true;
    }

    internal static bool TryParse(Uri? uri, out OsmiumUrlRoute route)
    {
        route = null!;
        if (uri is not { IsAbsoluteUri: true } || uri.OriginalString.Length > 256) return false;
        string raw = uri.OriginalString;
        if (raw.Equals("osmium://account", StringComparison.OrdinalIgnoreCase) ||
            raw.Equals("osmium://account/", StringComparison.OrdinalIgnoreCase))
        {
            route = OsmiumUrlRoute.Account();
            return true;
        }

        int split = raw.IndexOf('?');
        if (split < 0 || !(raw[..split].Equals("osmium://login", StringComparison.OrdinalIgnoreCase) ||
            raw[..split].Equals("osmium://login/", StringComparison.OrdinalIgnoreCase))) return false;
        var parts = raw[(split + 1)..].Split('&');
        if (parts.Length != 2) return false;
        if (parts[0].StartsWith("state=", StringComparison.Ordinal)) (parts[0], parts[1]) = (parts[1], parts[0]);
        if (!parts[0].StartsWith("ticket=", StringComparison.Ordinal) ||
            !parts[1].StartsWith("state=", StringComparison.Ordinal)) return false;
        string ticket = parts[0][7..];
        string state = parts[1][6..];
        if (!AccountLoginTicketRequest.IsValid(ticket, state)) return false;
        route = OsmiumUrlRoute.Login(ticket, state);
        return true;
    }
}
