using Osmium.App.Services;
using Osmium.Core.Models;
using Osmium.Core.Services;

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

Check(AccountCliPolicy.IsLoginKeyFlags(keyStdin: true, codeStdin: false, emailCodeStdin: false,
        acceptAgreements: false, json: true),
    "login-key accepts key-only stdin");
Check(!AccountCliPolicy.IsLoginKeyFlags(keyStdin: false, codeStdin: false, emailCodeStdin: false,
        acceptAgreements: false, json: true),
    "login-key still requires key stdin");
Check(AccountCliPolicy.IsLoginKeyFlags(keyStdin: true, codeStdin: false, emailCodeStdin: false,
        acceptAgreements: true, json: true),
    "login-key explicit agreements flag");
Check(AccountCliPolicy.IsLoginKeyFlags(keyStdin: true, codeStdin: false, emailCodeStdin: true,
        acceptAgreements: false, json: true),
    "login-key email code flags");
Check(!AccountCliPolicy.IsLoginKeyFlags(keyStdin: true, codeStdin: true, emailCodeStdin: true,
        acceptAgreements: false, json: true),
    "login-key rejects mixed TOTP and email flags");
Check(AccountCliPolicy.IsWhoAmIFlags(keyStdin: false, codeStdin: false, emailCodeStdin: false,
        acceptAgreements: false, json: true),
    "whoami JSON flags");
Check(!AccountCliPolicy.IsWhoAmIFlags(keyStdin: false, codeStdin: false, emailCodeStdin: false,
        acceptAgreements: true, json: true),
    "whoami rejects agreement flag");
Check(!AccountCliPolicy.ShouldReadCode(codeStdin: true, requiresTwoFa: false),
    "no-2FA does not read code stdin");
Check(AccountCliPolicy.ShouldReadCode(codeStdin: true, requiresTwoFa: true),
    "TWO_FA_REQUIRED reads code stdin");

var noCode = AccountLoginKeyRequest.Create(" key ", "device", "name", "Windows", "secret");
Check(!noCode.ContainsKey("code"), "no-2FA login/key omits code");
var correctCode = AccountLoginKeyRequest.Create("key", "device", "name", "Windows", "secret", "123456");
Check(correctCode.TryGetValue("code", out var code) && code as string == "123456",
    "correct TOTP is sent in the login request payload");
Check(AccountCliPolicy.ErrorName(OsmiumErrorCode.TwoFaInvalid) == "TWO_FA_INVALID",
    "wrong TOTP code is surfaced as TWO_FA_INVALID");

const string email = "person@example.com";
string? redacted = AccountCliPolicy.RedactEmail(email);
Check(redacted != null && redacted != email && !redacted.Contains("person", StringComparison.Ordinal),
    "account JSON email is redacted");
Check(AccountCliPolicy.RedactIdentifier("abcdef") == "ab***ef", "account JSON identifier is redacted");
Console.WriteLine("Windows URI, optional code stdin, no-2FA/TOTP/error-code and redacted JSON tests passed");
