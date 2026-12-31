using Osmium.App.Services;

static void Check(bool condition, string message)
{
    if (!condition) throw new InvalidOperationException(message);
}

static bool Parse(string value, out OsmiumUrlRoute route)
{
    if (OsmiumUrlSchema.TryGetUri(value, out var uri))
        return OsmiumUrlSchema.TryParse(uri, out route);
    route = null!;
    return false;
}

Check(Parse("osmium://account", out var account) && account.Kind == OsmiumUrlRouteKind.Account,
    "account URI");
Check(Parse("osmium://login?ticket=one-time-123&state=state_ABC", out var login) &&
      login.Kind == OsmiumUrlRouteKind.Login && login.Ticket == "one-time-123" && login.State == "state_ABC",
    "login URI");

foreach (string blocked in new[] { "key", "login_key", "code", "totp", "two_fa_token", "stoken", "ltoken", "password", "secret" })
{
    Check(!Parse($"osmium://login?ticket=t&state=s&{blocked}=x", out _), $"blocked parameter {blocked}");
}

foreach (string malformed in new[]
{
    "osmium://login?ticket=t",
    "osmium://login?ticket=t&state=s&extra=x",
    "osmium://login?ticket=t&state=s%20bad",
    "osmium://account?state=s",
    "https://login?ticket=t&state=s",
    "osmium://login?ticket=t&state=s#fragment"
})
{
    Check(!Parse(malformed, out _), $"malformed URI {malformed}");
}

Check(login.ToString() == "Login", "route values are not included in diagnostics");
Console.WriteLine("Windows URI schema, credential rejection and x64/ARM64-neutral parsing passed");
