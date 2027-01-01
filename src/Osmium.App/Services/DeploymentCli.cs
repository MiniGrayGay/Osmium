using System.Diagnostics;
using System.Text;
using System.Text.Json;
using Osmium.App.Helpers;
using Osmium.Core.Helpers;
using Osmium.Core.Models;
using Osmium.Core.Services;

namespace Osmium.App.Services;

internal static class DeploymentCli
{
    private static readonly JsonSerializerOptions Json = new(JsonSerializerDefaults.Web)
    {
        Encoder = System.Text.Encodings.Web.JavaScriptEncoder.UnsafeRelaxedJsonEscaping,
        DefaultIgnoreCondition = System.Text.Json.Serialization.JsonIgnoreCondition.WhenWritingNull
    };

    private static int Result(object response, int exit = 0)
    {
        Console.WriteLine(JsonSerializer.Serialize(response, Json));
        return exit;
    }

    private static int Error(string key, int exit = 1) =>
        Result(new { ok = false, error = key, message = LocalizationService.GetString(key) }, exit);

    internal static int Run(string[] args)
    {
        try
        {
            Console.OutputEncoding = new UTF8Encoding(false);
            if (args is [] or ["--help"]) return Result(new { help = LocalizationService.GetString("Cli_Help") });
            if (args is ["--status"]) return Status(new SettingsService(forManagement: true));
            if (args.Length > 0 && string.Equals(args[0], "account", StringComparison.OrdinalIgnoreCase))
                return RunAccount(args[1..]);
            var options = DeploymentOptions.Parse(args);
            if (options == null) return Error("Cli_Input", 2);
            if (!SystemServiceHelper.IsCurrentProcessElevated()) return Error("Cli_Elevation", 3);
            using var guard = ServiceAutoStartHelper.AcquireDesktopUiActiveMutex();
            if (guard == null || ServiceAutoStartHelper.IsServiceHostStreaming()) return Error("Cli_Busy", 4);
            var profile = new SettingsService(forManagement: true);
            bool enabled = ServiceAutoStartHelper.IsServiceAutoStartEnabled();
            if (enabled)
            {
                var service = new SettingsService(ServiceAutoStartHelper.GetServiceProfileDirectory(), true, true);
                if (service.HasStoredIdentity && service.Identity.DeviceId != profile.Identity.DeviceId)
                    return Error("Cli_Conflict", 4);
            }
            string? input = null;
            if (options.ReadFixed)
            {
                if (!Console.IsInputRedirected) return Error("Cli_Input", 2);
                Console.InputEncoding = new UTF8Encoding(false, true);
                input = Console.ReadLine()?.Trim();
                if (input is not { Length: >= 4 and <= 128 } || input.Any(char.IsControl))
                    return Error("Cli_Input", 2);
            }
            if (!options.Apply(profile, input, out var generated)) return Error("Cli_NoCode", 2);
            if (options.Install && !InstallService(profile)) return Error("Cli_Failed");
            if (enabled || options.Install)
            {
                var service = new SettingsService(ServiceAutoStartHelper.GetServiceProfileDirectory(), true, true);
                if (!service.HasStoredIdentity || service.Identity.DeviceId != profile.Identity.DeviceId ||
                    service.GetHostAccess() != profile.GetHostAccess() ||
                    service.Settings.HostLimitVideoRates != profile.Settings.HostLimitVideoRates ||
                    service.Settings.HostMaxBitrateKbps != profile.Settings.HostMaxBitrateKbps)
                    return Error("Cli_Failed");
                if (enabled) ServiceAutoStartHelper.SignalServiceHostYield(false);
            }
            return Status(profile, generated);
        }
        catch
        {
            return Error("Cli_Failed");
        }
    }

    private static int RunAccount(string[] args)
    {
        if (args is ["--help"] or ["-h"])
            return Result(new { help = LocalizationService.GetString("Cli_AccountHelp") });
        if (args.Length == 0) return Error("Cli_Input", 2);
        using var guard = ServiceAutoStartHelper.AcquireDesktopUiActiveMutex();
        if (guard == null) return Error("Cli_Busy", 4);
        return args[0].ToLowerInvariant() switch
        {
            "login-key" => RunAccountLoginKey(args[1..]),
            "whoami" => RunAccountWhoAmI(args[1..]),
            _ => Error("Cli_Input", 2)
        };
    }

    private static int RunAccountLoginKey(string[] args)
    {
        if (!ParseAccountFlags(args, requireKey: true, out var flags)) return Error("Cli_Input", 2);
        if (!Console.IsInputRedirected) return Error("Cli_Input", 2);

        try
        {
            Console.InputEncoding = new UTF8Encoding(false, true);
            string? key = ReadSecretLine(128);
            if (key == null || !IsLoginKeyInput(key))
                return Error("Cli_Input", 2);

            var settings = new SettingsService();
            using var log = new LoggingService(settings.DataDirectory);
            using var account = new AccountService(settings, log);
            if (flags.AcceptAgreements)
            {
                var agreements = account.GetAgreementsResultAsync().GetAwaiter().GetResult();
                if (!agreements.Ok || agreements.Data is null)
                {
                    if (agreements.Code == OsmiumErrorCode.AgreementsRequired ||
                        agreements.HttpStatusCode == 428)
                        return AgreementsFailure();
                    return AccountFailure(agreements, account);
                }
                account.SetAgreementConsent(account.GetServiceBaseUri(), agreements.Data);
                if (!account.HasAgreementConsent) return AgreementsFailure();
            }

            // Always make the first request without a code.  This lets a
            // passwordless account finish without a second stdin read and
            // avoids treating an email or CAPTCHA challenge as a TOTP step.
            var first = account.LoginWithKeyAsync(key).GetAwaiter().GetResult();
            if (first.RequiresTwoFa)
            {
                if ((!flags.CodeStdin && !flags.EmailCodeStdin) ||
                    first.TwoFaChallenge is not { TwoFaToken.Length: > 0 } challenge)
                    return AccountFailure(first, account);

                bool useEmail = flags.EmailCodeStdin;
                if (useEmail)
                {
                    var sent = account.SendTwoFaEmailAsync(challenge.TwoFaToken).GetAwaiter().GetResult();
                    if (sent.RequiresCaptcha || !sent.Ok)
                        return AccountFailure(sent, account, "email");
                }

                // Read the optional code only after the service explicitly
                // asks for TWO_FA_REQUIRED and, for email mode, after the
                // service confirms that the email was sent.
                string? code = ReadSecretLine(8);
                if (code == null || !IsTotpInput(code)) return Error("Cli_Input", 2);
                var verified = account.VerifyTwoFaLoginAsync(challenge.TwoFaToken, code, useEmail).GetAwaiter().GetResult();
                if (verified.Ok && verified.Data is { Stoken.Length: > 0, Ltoken.Length: > 0 } session)
                    account.ApplyLoginSession(session.Email, session);
                return AccountResult(verified, account, useEmail ? "email" : "totp");
            }

            if (first.Ok && first.Data is { Stoken.Length: > 0, Ltoken.Length: > 0 })
                return AccountResult(first, account);
            return AccountResult(first, account);
        }
        catch
        {
            // Never print exception text here.  HTTP exceptions can contain a
            // request URI, and a request URI may contain a one-time ticket.
            return Result(new { ok = false, authenticated = false, error = "CLI_FAILED" }, 1);
        }
    }

    private static int RunAccountWhoAmI(string[] args)
    {
        if (!ParseAccountFlags(args, requireKey: false, out _)) return Error("Cli_Input", 2);

        try
        {
            var settings = new SettingsService();
            using var log = new LoggingService(settings.DataDirectory);
            using var account = new AccountService(settings, log);
            if (!account.IsLoggedIn)
            {
                return Result(new { ok = true, authenticated = false, loggedIn = false, status = "signed_out" });
            }

            var status = account.GetAccountStatusAsync().GetAwaiter().GetResult();
            if (!status.Ok)
                return AccountFailure(status, account);
            return AccountSnapshot(account);
        }
        catch
        {
            return Result(new { ok = false, authenticated = false, error = "CLI_FAILED" }, 1);
        }
    }

    private static bool ParseAccountFlags(string[] args, bool requireKey, out AccountCliFlags flags)
    {
        flags = default;
        bool keyStdin = false, codeStdin = false, emailCodeStdin = false, acceptAgreements = false, json = false;
        foreach (string arg in args)
        {
            switch (arg.ToLowerInvariant())
            {
                case "--key-stdin" when !keyStdin:
                    keyStdin = true;
                    break;
                case "--code-stdin" when !codeStdin:
                    codeStdin = true;
                    break;
                case "--email-code-stdin" when !emailCodeStdin:
                    emailCodeStdin = true;
                    break;
                case "--accept-agreements" when !acceptAgreements:
                    acceptAgreements = true;
                    break;
                case "--json" when !json:
                    json = true;
                    break;
                default:
                    return false;
            }
        }

        flags = new AccountCliFlags(keyStdin, codeStdin, emailCodeStdin, acceptAgreements, json);
        return requireKey
            ? AccountCliPolicy.IsLoginKeyFlags(keyStdin, codeStdin, emailCodeStdin, acceptAgreements, json)
            : AccountCliPolicy.IsWhoAmIFlags(keyStdin, codeStdin, emailCodeStdin, acceptAgreements, json);
    }

    private static string? ReadSecretLine(int maxLength)
    {
        var line = new char[maxLength];
        try
        {
            var length = 0;
            while (true)
            {
                int next = Console.In.Read();
                if (next is -1 or '\n' or '\r')
                {
                    if (next == '\r' && Console.In.Peek() == '\n') Console.In.Read();
                    return length == 0 ? null : new string(line, 0, length);
                }
                if (length >= maxLength || next < 33 || next > 126) return null;
                line[length++] = (char)next;
            }
        }
        finally { Array.Clear(line); }
    }

    private static bool IsLoginKeyInput(string value) =>
        value.Length is >= 24 and <= 128 && value.StartsWith("osmk_", StringComparison.Ordinal) &&
        value.All(c => char.IsAsciiLetterOrDigit(c) || c is '-' or '_');

    private static bool IsTotpInput(string value) =>
        value.Length == 6 && value.All(char.IsAsciiDigit);

    private static int AccountResult(AccountApiResult<AccountLoginSessionData> result, AccountService account,
        string? factor = null)
    {
        if (result.Ok && result.Data is { Stoken.Length: > 0, Ltoken.Length: > 0 })
            return AccountSnapshot(account);
        return AccountFailure(result, account, factor);
    }

    private static int AgreementsFailure() => Result(new
    {
        ok = false,
        authenticated = false,
        status = "AGREEMENTS_REQUIRED",
        error = "AGREEMENTS_REQUIRED",
        code = OsmiumErrorCode.AgreementsRequired,
        httpStatus = 428,
        agreementsRequired = true
    }, 1);

    private static int AccountFailure<T>(AccountApiResult<T> result, AccountService account, string? factor = null)
    {
        string name = AccountCliPolicy.ErrorName(result.Code);

        int exit = result.Code is OsmiumErrorCode.TwoFaInvalid or OsmiumErrorCode.LoginKeyInvalid ? 5 : 1;
        return Result(new
        {
            ok = false,
            authenticated = false,
            status = name,
            error = name,
            code = result.Code,
            httpStatus = result.HttpStatusCode,
            twoFaRequired = result.RequiresTwoFa,
            captchaRequired = result.RequiresCaptcha,
            agreementsRequired = result.Code == OsmiumErrorCode.AgreementsRequired,
            factor,
            retryAfterSeconds = result.RetryAfter.HasValue
                ? (int?)Math.Max(0, (int)Math.Ceiling(result.RetryAfter.Value.TotalSeconds))
                : null
        }, exit);
    }

    private static int AccountSnapshot(AccountService account)
    {
        return Result(new
        {
            ok = true,
            authenticated = account.IsLoggedIn,
            loggedIn = account.IsLoggedIn,
            status = account.IsLoggedIn ? "authenticated" : "signed_out",
            userId = AccountCliPolicy.RedactIdentifier(account.CurrentUserId),
            username = AccountCliPolicy.RedactDisplay(account.CurrentUsername),
            email = AccountCliPolicy.RedactEmail(account.CurrentEmail),
            recoveryEmail = AccountCliPolicy.RedactEmail(account.CurrentRecoveryEmail),
            accountStatus = account.AccountStatus,
            locked = account.IsLocked,
            lockedAt = account.IsLocked ? account.LockedAt : null,
            hasEmail = account.HasEmail,
            hasRecoveryEmail = account.HasRecoveryEmail,
            hasPassword = account.HasPassword,
            twoFaEnabled = account.TwoFaEnabled,
            boundDeviceId = AccountCliPolicy.RedactIdentifier(account.BoundDeviceId)
        });
    }

    private readonly record struct AccountCliFlags(bool KeyStdin, bool CodeStdin, bool EmailCodeStdin,
        bool AcceptAgreements, bool Json);

    private static int Status(SettingsService profile, string? generated = null)
    {
        bool initialized = profile.HasStoredIdentity;
        bool serviceEnabled = ServiceAutoStartHelper.IsServiceAutoStartEnabled();
        bool serviceRunning = SystemServiceHelper.IsServiceReady();
        return Result(new
        {
            ok = true,
            initialized,
            deviceId = initialized ? profile.Identity.DeviceId : null,
            online = initialized && ServiceAutoStartHelper.IsOnline(profile.Identity),
            serviceEnabled,
            serviceRunning,
            allowRemote = initialized && profile.Settings.AllowRemoteControl,
            auth = initialized ? profile.AccessMode.ToString().ToLowerInvariant() : null,
            bitrateKbps = profile.Settings.HostLimitVideoRates ? profile.Settings.HostMaxBitrateKbps : 0,
            generatedCode = generated
        });
    }

    private static bool InstallService(SettingsService profile)
    {
        string? sid = ServiceAutoStartHelper.GetCurrentUserSidString();
        if (string.IsNullOrWhiteSpace(sid)) return false;
        var info = new ProcessStartInfo(Path.Combine(AppContext.BaseDirectory, "Osmium.exe"))
        {
            UseShellExecute = false,
            CreateNoWindow = true,
            ArgumentList = { "--enable-boot-service", "--data-dir", profile.DataDirectory, "--owner-sid", sid }
        };
        profile.StageServiceIdentityForElevation();
        try
        {
            using var process = Process.Start(info);
            return process != null && process.WaitForExit(60000) && process.ExitCode == 0;
        }
        finally
        {
            DpapiStorageHelper.SecureDeleteFile(Path.Combine(profile.DataDirectory, ServiceAutoStartHelper.ServiceIdentityFileName));
        }
    }
}

internal sealed record DeploymentOptions(bool Install, HostAccessMode? Mode, bool ReadFixed, bool Rotate, int? Limit)
{
    internal static DeploymentOptions? Parse(string[] args)
    {
        bool install = false, readFixed = false, rotate = false;
        int? limit = null;
        HostAccessMode? mode = null;
        for (int i = 0; i < args.Length; ++i)
        {
            switch (args[i])
            {
                case "--install" when !install: install = true; break;
                case "--rotate" when !rotate: rotate = true; break;
                case "--fixed-stdin" when !readFixed: readFixed = true; break;
                case "--auth" when mode == null && i + 1 < args.Length:
                    mode = args[++i] switch
                    {
                        "fixed" => HostAccessMode.Fixed,
                        "approval" => HostAccessMode.Approval,
                        "temporary" => HostAccessMode.Temporary,
                        _ => null
                    };
                    if (mode == null) return null;
                    break;
                case "--bitrate-kbps" when limit == null && i + 1 < args.Length:
                    if (!int.TryParse(args[++i], out int kbps) || kbps is not (0 or >= 2000 and <= 500000))
                        return null;
                    limit = kbps;
                    break;
                default: return null;
            }
        }
        if (readFixed && (rotate || mode is not (null or HostAccessMode.Fixed))) return null;
        return new(install, mode, readFixed, rotate, limit);
    }

    internal bool Apply(SettingsService profile, string? input, out string? generated)
    {
        generated = null;
        bool freshInstall = Install && !profile.HasStoredIdentity;
        var mode = Mode ?? (ReadFixed || freshInstall ? HostAccessMode.Fixed : profile.AccessMode);
        if (Rotate || (freshInstall && mode == HostAccessMode.Fixed && input == null))
        {
            generated = DeviceIdentity.GenerateAccessCode(mode == HostAccessMode.Fixed ? 20 : 6);
            if (mode == HostAccessMode.Fixed) input = generated;
            else profile.Identity.TemporaryAccessCode = generated;
        }
        if (Limit is int limit)
        {
            if (!profile.Settings.HostLimitVideoRates && limit != 0)
                profile.Settings.HostMaxFps = OsmiumSettings.MaxStreamFps;
            profile.Settings.HostLimitVideoRates = limit != 0;
            if (limit != 0) profile.Settings.HostMaxBitrateKbps = limit;
        }
        Directory.CreateDirectory(profile.DataDirectory);
        return profile.SetAccessMode(mode, input);
    }
}
