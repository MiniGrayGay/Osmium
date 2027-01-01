using System;
using System.ComponentModel;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;

internal static class SetupHost
{
    private static string Quote(string arg)
    {
        var result = new StringBuilder("\"");
        int slashes = 0;
        foreach (char c in arg)
        {
            if (c == '\\') { slashes++; continue; }
            result.Append('\\', c == '"' ? slashes * 2 + 1 : slashes);
            result.Append(c);
            slashes = 0;
        }
        return result.Append('\\', slashes * 2).Append('"').ToString();
    }

    private static int Main(string[] args)
    {
        try
        {
            bool quiet = args.Any(s => string.Equals(s, "/SILENT", StringComparison.OrdinalIgnoreCase) ||
                                       string.Equals(s, "/VERYSILENT", StringComparison.OrdinalIgnoreCase));
            string options = "/SP- /VERYSILENT /SUPPRESSMSGBOXES /NORESTART";
            if (!quiet) options += " /OSMIUMUI=1";
#if REMOVE
            if (args.Length < 2 || !System.Text.RegularExpressions.Regex.IsMatch(args[0], @"^unins[0-9]{3,}\.exe$", System.Text.RegularExpressions.RegexOptions.IgnoreCase))
                return 1;
            int pid;
            if (!int.TryParse(args[1], out pid) || pid <= 0) return 1;
            try
            {
                using (var process = Process.GetProcessById(pid))
                    if (!process.WaitForExit(30000)) return 1;
            }
            catch (ArgumentException) { }
            string uninstaller = Path.GetFullPath(Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "..", args[0]));
            using (var engine = Process.Start(new ProcessStartInfo(uninstaller, options) { UseShellExecute = true, WorkingDirectory = Environment.SystemDirectory }))
                return engine == null ? 1 : 0;
#else
            string local = Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData);
            if (string.IsNullOrWhiteSpace(local) || !Path.IsPathRooted(local)) return 1;
            options += " " + Quote("/OSMIUMLOCALAPPDATA=" + local);
            var extra = args.Where(s => !s.StartsWith("/OSMIUMUI", StringComparison.OrdinalIgnoreCase) &&
                                        !s.StartsWith("/OSMIUMLOCALAPPDATA", StringComparison.OrdinalIgnoreCase) &&
                                        !s.Equals("/SILENT", StringComparison.OrdinalIgnoreCase) &&
                                        !s.Equals("/VERYSILENT", StringComparison.OrdinalIgnoreCase));
            options += " " + string.Join(" ", extra.Select(Quote));
            string directory = Path.Combine(Path.GetTempPath(), "Osmium-" + Guid.NewGuid().ToString("N"));
            string path = Path.Combine(directory, "Osmium_Setup.exe");
            Directory.CreateDirectory(directory);
            try
            {
                using (var source = Assembly.GetExecutingAssembly().GetManifestResourceStream("Setup"))
                using (var target = new FileStream(path, FileMode.CreateNew, FileAccess.Write, FileShare.None))
                    source.CopyTo(target);
                using (var file = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read))
                using (var engine = Process.Start(new ProcessStartInfo(path, options) { UseShellExecute = true }))
                {
                    if (engine == null) return 1;
                    engine.WaitForExit();
                    return engine.ExitCode;
                }
            }
            finally
            {
                try { File.Delete(path); Directory.Delete(directory); }
                catch (IOException) { }
                catch (UnauthorizedAccessException) { }
            }
#endif
        }
        catch (Win32Exception error) { return error.NativeErrorCode == 1223 ? 2 : 1; }
        catch (IOException) { return 1; }
        catch (UnauthorizedAccessException) { return 1; }
    }
}
