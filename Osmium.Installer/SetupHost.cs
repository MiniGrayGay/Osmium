using System;
using System.ComponentModel;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
#if !REMOVE
using System.Globalization;
using System.IO.Compression;
using System.IO.Pipes;
using System.Runtime.InteropServices;
using System.Security.Principal;
using Microsoft.Win32;
using Microsoft.Win32.SafeHandles;
#endif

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

#if !REMOVE
    [DllImport("kernel32.dll")]
    private static extern bool GetNamedPipeServerProcessId(SafePipeHandle pipe, out uint pid);

    private static string DefaultFolder(string local, bool update)
    {
        string folder = Path.Combine(local, "Programs", "Osmium");
        using (var machine = RegistryKey.OpenBaseKey(RegistryHive.LocalMachine, RegistryView.Registry64))
        using (var product = machine.OpenSubKey(@"SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{D84B93F2-6C1E-4A95-8B27-5E3C1094F6A2}_is1"))
        {
            if (product == null) return folder;
            string previous = (product.GetValue("Inno Setup: App Path") as string ?? "").TrimEnd('\\');
            if (previous.Length < 4 || previous.Length > 220 || previous.Substring(1, 2) != @":\" ||
                !File.Exists(Path.Combine(previous, "Osmium.exe"))) return folder;
            if (update) return previous;
            if (previous.EndsWith(@"\AppData\Local\Programs\Osmium", StringComparison.OrdinalIgnoreCase)) return folder;
            foreach (var key in new[] { Environment.SpecialFolder.ProgramFiles, Environment.SpecialFolder.ProgramFilesX86 })
                if (string.Equals(previous, Path.Combine(Environment.GetFolderPath(key), "Osmium"), StringComparison.OrdinalIgnoreCase))
                    return folder;
            return previous;
        }
    }

    private static void ExtractInterface(string directory)
    {
        string root = Path.GetFullPath(directory) + Path.DirectorySeparatorChar;
        using (var archive = new ZipArchive(Assembly.GetExecutingAssembly().GetManifestResourceStream("Frontend"), ZipArchiveMode.Read))
        {
            foreach (var entry in archive.Entries)
            {
                string path = Path.GetFullPath(Path.Combine(root, entry.FullName));
                if (!path.StartsWith(root, StringComparison.OrdinalIgnoreCase)) throw new InvalidDataException();
                Directory.CreateDirectory(Path.GetDirectoryName(path));
                using (var file = new FileStream(path, FileMode.CreateNew, FileAccess.Write, FileShare.None))
                using (var source = entry.Open())
                    source.CopyTo(file);
            }
        }
    }

    private static void RemoveStagingDirectory(string directory)
    {
        var root = new DirectoryInfo(Path.GetTempPath());
        var target = new DirectoryInfo(directory);
        if (!target.Exists || target.Parent == null ||
            !string.Equals(target.Parent.FullName.TrimEnd('\\'), root.FullName.TrimEnd('\\'), StringComparison.OrdinalIgnoreCase) ||
            !System.Text.RegularExpressions.Regex.IsMatch(target.Name, @"\AOsmium-[a-f0-9]{32}\z") ||
            (target.Attributes & FileAttributes.ReparsePoint) != 0) return;
        target.Delete(true);
    }

    private static void ForwardProgress(NamedPipeServerStream updates, NamedPipeClientStream ui, Process engine)
    {
        var connection = updates.BeginWaitForConnection(null, null);
        using (var ready = connection.AsyncWaitHandle)
        {
            while (!ready.WaitOne(100))
                if (engine.HasExited) return;
            updates.EndWaitForConnection(connection);
        }
        byte[] message = new byte[1024];
        int length;
        while ((length = updates.Read(message, 0, message.Length)) != 0)
        {
            if (length % 2 != 0 || !updates.IsMessageComplete) return;
            ui.Write(message, 0, length);
        }
    }

    private static int RunEngine(string directory, string options, NamedPipeServerStream updates, NamedPipeClientStream ui)
    {
        string path = Path.Combine(directory, "Osmium_Setup.exe");
        using (var source = Assembly.GetExecutingAssembly().GetManifestResourceStream("Setup"))
        using (var target = new FileStream(path, FileMode.CreateNew, FileAccess.Write, FileShare.None))
            source.CopyTo(target);
        using (var file = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read))
        using (var engine = Process.Start(new ProcessStartInfo(path, options) { UseShellExecute = true, WorkingDirectory = Environment.SystemDirectory }))
        {
            if (engine == null) return 1;
            if (updates != null)
            {
                try { ForwardProgress(updates, ui, engine); }
                catch (IOException) { }
            }
            engine.WaitForExit();
            return engine.ExitCode;
        }
    }

    private static int RunInteractive(string directory, string options, string folder)
    {
        string frontend = Path.Combine(directory, "UI");
        ExtractInterface(frontend);
        string name = "OsmiumSetup-" + Guid.NewGuid().ToString("N");
        string version = Assembly.GetExecutingAssembly().GetName().Version.ToString();
        string language = CultureInfo.CurrentUICulture.TwoLetterISOLanguageName == "zh" ? "chs" : "en";
        bool startup = Registry.GetValue(@"HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run", "Osmium", null) != null;
        string encoded = BitConverter.ToString(Encoding.Unicode.GetBytes(folder)).Replace("-", "");
        string pid = Process.GetCurrentProcess().Id.ToString(CultureInfo.InvariantCulture);
        string arguments = string.Join(" ", language, version, startup ? "1111" : "1110", encoded, "install", name, pid);
        string program = Path.Combine(frontend, "Osmium.Setup.UI.exe");
        using (var window = Process.Start(new ProcessStartInfo(program, arguments) { UseShellExecute = false, WorkingDirectory = frontend }))
        {
            if (window == null) return 1;
            try
            {
                using (var ui = new NamedPipeClientStream(".", name, PipeDirection.InOut, PipeOptions.None, TokenImpersonationLevel.Identification))
                {
                    ui.Connect(20000);
                    uint owner;
                    if (!GetNamedPipeServerProcessId(ui.SafePipeHandle, out owner) || owner != window.Id) return 1;
                    ui.ReadMode = PipeTransmissionMode.Message;
                    byte[] buffer = new byte[2048];
                    int size = ui.Read(buffer, 0, buffer.Length);
                    if (size == 0 || size % 2 != 0 || !ui.IsMessageComplete) return 2;
                    string choice = Encoding.Unicode.GetString(buffer, 0, size);
                    if (choice == "cancel") return 2;
                    if (!System.Text.RegularExpressions.Regex.IsMatch(choice, @"\Ainstall:[01]{5}:(?:[0-9A-F]{4}){4,220}\z")) return 1;
                    string id = Guid.NewGuid().ToString("N");
                    using (var updates = new NamedPipeServerStream("OsmiumProgress-" + id, PipeDirection.In, 1,
                        PipeTransmissionMode.Message, PipeOptions.Asynchronous, 4096, 4096))
                    {
                        options += " /OSMIUMCHANNEL=" + id + " /OSMIUMPARENT=" + pid + " /OSMIUMPLAN=" + choice;
                        return RunEngine(directory, options, updates, ui);
                    }
                }
            }
            finally
            {
                window.WaitForExit();
            }
        }
    }
#endif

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
                                        !s.StartsWith("/OSMIUMPLAN", StringComparison.OrdinalIgnoreCase) &&
                                        !s.StartsWith("/OSMIUMCHANNEL", StringComparison.OrdinalIgnoreCase) &&
                                        !s.StartsWith("/OSMIUMPARENT", StringComparison.OrdinalIgnoreCase) &&
                                        !s.Equals("/SILENT", StringComparison.OrdinalIgnoreCase) &&
                                        !s.Equals("/VERYSILENT", StringComparison.OrdinalIgnoreCase));
            options += " " + string.Join(" ", extra.Select(Quote));
            string directory = Path.Combine(Path.GetTempPath(), "Osmium-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(directory);
            try
            {
                bool configured = args.Any(arg => System.Text.RegularExpressions.Regex.IsMatch(arg,
                    @"^/(DIR|LOADINF|TASKS|MERGETASKS|LANG)=", System.Text.RegularExpressions.RegexOptions.IgnoreCase));
                if (quiet || configured) return RunEngine(directory, options, null, null);
                bool update = args.Any(arg => arg.Equals("/OSMIUMUPDATE=1", StringComparison.OrdinalIgnoreCase));
                return RunInteractive(directory, options, DefaultFolder(local, update));
            }
            finally
            {
                try { RemoveStagingDirectory(directory); }
                catch (IOException) { }
                catch (UnauthorizedAccessException) { }
            }
#endif
        }
        catch (Win32Exception error) { return error.NativeErrorCode == 1223 ? 2 : 1; }
        catch (TimeoutException) { return 1; }
        catch (IOException) { return 1; }
        catch (UnauthorizedAccessException) { return 1; }
    }
}
