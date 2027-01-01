using Microsoft.Win32;

namespace Osmium.App.Services;

internal static class ProtocolRegistration
{
    private const string ProtocolKey = @"Software\Classes\osmium";

    internal static bool TryRunCommand(string argument, out int exitCode)
    {
        if (string.Equals(argument, "--register-protocol", StringComparison.OrdinalIgnoreCase))
        {
            exitCode = RegisterForCurrentUser() ? 0 : 1;
            return true;
        }

        if (string.Equals(argument, "--unregister-protocol", StringComparison.OrdinalIgnoreCase))
        {
            exitCode = UnregisterForCurrentUser() ? 0 : 1;
            return true;
        }

        exitCode = 0;
        return false;
    }

    private static string ExpectedCommand(string executable) => $"\"{executable}\" --protocol \"%1\"";

    internal static bool IsRegisteredForCurrentUser()
    {
        string? executable = Environment.ProcessPath;
        if (string.IsNullOrWhiteSpace(executable) || !File.Exists(executable)) return false;
        try
        {
            using var command = Registry.CurrentUser.OpenSubKey(ProtocolKey + @"\shell\open\command");
            return string.Equals(command?.GetValue(null) as string, ExpectedCommand(executable),
                StringComparison.OrdinalIgnoreCase);
        }
        catch (IOException)
        {
            return false;
        }
        catch (UnauthorizedAccessException)
        {
            return false;
        }
    }

    internal static void EnsureRegisteredForCurrentUser()
    {
        if (!IsRegisteredForCurrentUser()) RegisterForCurrentUser();
    }

    internal static bool RegisterForCurrentUser()
    {
        string? executable = Environment.ProcessPath;
        if (string.IsNullOrWhiteSpace(executable) || !File.Exists(executable)) return false;

        try
        {
            using var protocol = Registry.CurrentUser.CreateSubKey(ProtocolKey);
            if (protocol == null) return false;
            protocol.SetValue(null, "URL:Osmium Protocol", RegistryValueKind.String);
            protocol.SetValue("URL Protocol", string.Empty, RegistryValueKind.String);

            using (var icon = protocol.CreateSubKey("DefaultIcon"))
            {
                if (icon == null) return false;
                icon.SetValue(null, $"{executable},0", RegistryValueKind.String);
            }

            using (var command = protocol.CreateSubKey(@"shell\open\command"))
            {
                if (command == null) return false;
                command.SetValue(null, ExpectedCommand(executable), RegistryValueKind.String);
            }

            return true;
        }
        catch (IOException)
        {
            return false;
        }
        catch (UnauthorizedAccessException)
        {
            return false;
        }
    }

    internal static bool UnregisterForCurrentUser()
    {
        try
        {
            if (!IsRegisteredForCurrentUser()) return true;
            Registry.CurrentUser.DeleteSubKeyTree(ProtocolKey, throwOnMissingSubKey: false);
            return true;
        }
        catch (IOException)
        {
            return false;
        }
        catch (UnauthorizedAccessException)
        {
            return false;
        }
    }
}
