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
string validTicket = "lticket_" + new string('T', 43);
string validState = new string('S', 43);
string loginUri = $"osmium://login?ticket={validTicket}&state={validState}";
Check(Parse(loginUri, out var login) && login.Kind == OsmiumUrlRouteKind.Login &&
      login.Ticket == validTicket && login.State == validState, "login URI");
Check(Parse($"osmium://login?state={validState}&ticket={validTicket}", out _), "state first");
Check(!Parse(loginUri + "#", out _), "empty fragment");
Check(!Parse(loginUri.Replace("login?", "login/../?"), out _), "normalized path");
Check(!Parse(loginUri.Replace("ticket=", "ticket=%00"), out _), "escaped character");
Check(!Parse(loginUri + "&state=" + validState, out _), "duplicate state");

foreach (string blocked in new[] { "key", "login_key", "code", "totp", "two_fa_token", "stoken", "ltoken", "password", "secret" })
{
    Check(!Parse($"{loginUri}&{blocked}=x", out _), $"blocked parameter {blocked}");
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
Check(AccountCliPolicy.ErrorName(OsmiumErrorCode.NetworkError) == "NETWORK_ERROR",
    "agreement fetch network failure is surfaced as NETWORK_ERROR");
Check(AccountCliPolicy.ErrorName(OsmiumErrorCode.InvalidResponse) == "INVALID_RESPONSE",
    "invalid agreement manifest is surfaced as INVALID_RESPONSE");
Check(AccountCliPolicy.ErrorName(OsmiumErrorCode.UpstreamError) == "UPSTREAM_ERROR",
    "upstream failure is surfaced as UPSTREAM_ERROR");
Check(AccountCliPolicy.ErrorName(OsmiumErrorCode.AgreementsRequired) == "AGREEMENTS_REQUIRED",
    "agreements required is surfaced as AGREEMENTS_REQUIRED");

var ticketPayload = AccountLoginTicketRequest.Create(
    " ticket-123 ", " state-abc ", "123456789", "Desktop", "Windows", "device-secret");
Check(ticketPayload.TryGetValue("ticket", out var ticketValue) && ticketValue as string == "ticket-123",
    "ticket payload trims ticket");
Check(ticketPayload.TryGetValue("state", out var stateValue) && stateValue as string == "state-abc",
    "ticket payload includes trimmed state");
Check(ticketPayload.TryGetValue("target", out var target) && target as string == "desktop",
    "ticket payload uses desktop target");
Check(ticketPayload.TryGetValue("scope", out var scope) && scope as string == "client",
    "ticket payload uses client scope");
Check(ticketPayload.TryGetValue("target_scope", out var targetScope) && targetScope as string == "client",
    "ticket payload uses client target_scope");
Check(ticketPayload.TryGetValue("platform", out var platform) && platform as string == "windows",
    "ticket payload uses windows platform");
Check(ticketPayload.TryGetValue("device_secret", out var secret) && secret as string == "device-secret",
    "ticket payload includes device secret");

const string email = "person@example.com";
string? redacted = AccountCliPolicy.RedactEmail(email);
Check(redacted != null && redacted != email && !redacted.Contains("person", StringComparison.Ordinal),
    "account JSON email is redacted");
Check(AccountCliPolicy.RedactIdentifier("abcdef") == "ab***ef", "account JSON identifier is redacted");
Console.WriteLine("Windows URI, optional code stdin, no-2FA/TOTP/error-code and redacted JSON tests passed");
