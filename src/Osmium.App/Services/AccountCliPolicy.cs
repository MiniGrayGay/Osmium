using Osmium.Core.Models;

namespace Osmium.App.Services;

internal static class AccountCliPolicy
{
    internal static bool IsLoginKeyFlags(bool keyStdin, bool codeStdin, bool emailCodeStdin,
        bool acceptAgreements, bool json) =>
        json && keyStdin && !(codeStdin && emailCodeStdin);

    internal static bool IsWhoAmIFlags(bool keyStdin, bool codeStdin, bool emailCodeStdin,
        bool acceptAgreements, bool json) =>
        json && !keyStdin && !codeStdin && !emailCodeStdin && !acceptAgreements;

    internal static bool ShouldReadCode(bool codeStdin, bool requiresTwoFa) =>
        codeStdin && requiresTwoFa;

    internal static string ErrorName(int code) => code switch
    {
        OsmiumErrorCode.CaptchaRequired => "CAPTCHA_REQUIRED",
        OsmiumErrorCode.TwoFaRequired => "TWO_FA_REQUIRED",
        OsmiumErrorCode.TwoFaInvalid => "TWO_FA_INVALID",
        OsmiumErrorCode.LoginKeyInvalid => "LOGIN_KEY_INVALID",
        OsmiumErrorCode.AgreementsRequired => "AGREEMENTS_REQUIRED",
        OsmiumErrorCode.NetworkError => "NETWORK_ERROR",
        OsmiumErrorCode.CertificateValidationFailed => "CERTIFICATE_VALIDATION_FAILED",
        OsmiumErrorCode.InvalidResponse or OsmiumErrorCode.ParseError => "INVALID_RESPONSE",
        OsmiumErrorCode.UpstreamError => "UPSTREAM_ERROR",
        _ => "AUTH_FAILED"
    };

    internal static string? RedactIdentifier(string? value)
    {
        if (string.IsNullOrWhiteSpace(value)) return null;
        string trimmed = value.Trim();
        return trimmed.Length <= 4 ? "***" : trimmed[..2] + "***" + trimmed[^2..];
    }

    internal static string? RedactDisplay(string? value)
    {
        if (string.IsNullOrWhiteSpace(value)) return null;
        string trimmed = value.Trim();
        return trimmed.Length <= 1 ? "***" : trimmed[..1] + "***";
    }

    internal static string? RedactEmail(string? value)
    {
        if (string.IsNullOrWhiteSpace(value)) return null;
        string trimmed = value.Trim();
        int at = trimmed.LastIndexOf('@');
        if (at <= 0 || at == trimmed.Length - 1) return RedactDisplay(trimmed);
        string local = trimmed[..at];
        string domain = trimmed[at..];
        return (local.Length <= 1 ? "***" : local[..1] + "***") + domain;
    }
}
