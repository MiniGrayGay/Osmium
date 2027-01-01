namespace Osmium.Core.Services;

public static class ClientLanguage
{
    public static IReadOnlyList<string> Supported { get; } = Array.AsReadOnly(new[]
    {
        "de-DE", "en-US", "es-ES", "es-MX", "fr-FR", "hi-IN", "id-ID", "it-IT",
        "ja-JP", "ko-KR", "pt-BR", "ru-RU", "zh-CN", "zh-HK", "zh-TW"
    });

    public static string? Match(string? value)
    {
        if (string.IsNullOrWhiteSpace(value) || value.Length > 64) return null;
        string[] parts = value.Replace('_', '-').ToUpperInvariant().Split('-');
        if (parts[0] == "ZH")
        {
            if (parts.Contains("HANS")) return "zh-CN";
            if (parts.Contains("HK") || parts.Contains("MO")) return "zh-HK";
            return parts.Contains("HANT") || parts.Contains("TW") ? "zh-TW" : "zh-CN";
        }
        if (parts[0] == "ES")
        {
            return parts.Skip(1).Any(part => part is "419" or "AR" or "BO" or "BZ" or "CL" or "CO" or "CR"
                or "CU" or "DO" or "EC" or "GT" or "HN" or "MX" or "NI" or "PA" or "PE" or "PR" or "PY"
                or "SV" or "US" or "UY" or "VE") ? "es-MX" : "es-ES";
        }
        return Supported.FirstOrDefault(tag => tag.StartsWith(parts[0] + "-", StringComparison.OrdinalIgnoreCase));
    }
}
