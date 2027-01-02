using System.Buffers.Binary;
using System.IO.Pipes;
using System.Runtime.InteropServices;
using System.Security.AccessControl;
using System.Security.Principal;
using System.Security.Cryptography;
using System.Text.Json;
using Microsoft.Win32.SafeHandles;
using Osmium.PluginSdk;

namespace Osmium.Plugins;

internal sealed class Worker : IDisposable
{
    private const string Prefix = "Osmium-Plugin-";
    private const string Marker = "osmium.lease";
    private static int _recovered;
    private readonly string _folder;
    private readonly string _profile;
    private readonly FileStream _lease;
    private readonly SafeFileHandle _job;
    private readonly SafeFileHandle _child;
    private readonly AnonymousPipeServerStream _send;
    private readonly AnonymousPipeServerStream _receive;
    private int _disposed;

    [DllImport("kernel32.dll")]
    private static extern bool GetExitCodeProcess(SafeFileHandle process, out uint exitCode);
    [DllImport("kernel32.dll")]
    private static extern uint WaitForSingleObject(SafeFileHandle handle, uint milliseconds);

    internal static void Recover()
    {
        if (Interlocked.Exchange(ref _recovered, 1) != 0) return;
        try
        {
            var root = new DirectoryInfo(Path.GetTempPath());
            foreach (var folder in root.EnumerateDirectories(Prefix + "*", SearchOption.TopDirectoryOnly))
            {
                try
                {
                    if (!Guid.TryParseExact(folder.Name.AsSpan(Prefix.Length), "N", out var id) ||
                        (folder.Attributes & FileAttributes.ReparsePoint) != 0) continue;
                    string marker = Path.Combine(folder.FullName, Marker);
                    if (!File.Exists(marker)) continue;
                    using (var lease = new FileStream(marker, FileMode.Open, FileAccess.Read, FileShare.None))
                    {
                        if (lease.Length is < 1 or > 4096) continue;
                        var blob = new byte[(int)lease.Length];
                        lease.ReadExactly(blob);
                        if (!ProtectedData.Unprotect(blob, null, DataProtectionScope.CurrentUser).AsSpan()
                            .SequenceEqual(id.ToByteArray())) continue;
                    }
                    Sandbox.DeleteAppContainerProfile("Osmium.Plugin." + id.ToString("N"));
                    folder.Delete(true);
                }
                catch (Exception e) when (e is IOException or UnauthorizedAccessException or CryptographicException) { }
            }
        }
        catch (Exception e) when (e is IOException or UnauthorizedAccessException) { }
    }

    internal Worker(string runtime, Package package)
    {
        var id = Guid.NewGuid();
        _folder = Path.Combine(Path.GetTempPath(), Prefix + id.ToString("N"));
        _profile = "Osmium.Plugin." + id.ToString("N");
        nint sid = Sandbox.NewSid(_profile);
        try
        {
            using var user = WindowsIdentity.GetCurrent();
            var rights = new DirectorySecurity();
            rights.SetAccessRuleProtection(true, false);
            const InheritanceFlags inherit = InheritanceFlags.ContainerInherit | InheritanceFlags.ObjectInherit;
            rights.AddAccessRule(new(user.User!, FileSystemRights.FullControl, inherit, PropagationFlags.None, AccessControlType.Allow));
            rights.AddAccessRule(new(new SecurityIdentifier(sid), FileSystemRights.ReadAndExecute, inherit, PropagationFlags.None, AccessControlType.Allow));
            new DirectoryInfo(_folder).Create(rights);
            _lease = new FileStream(Path.Combine(_folder, Marker), FileMode.CreateNew, FileAccess.Write, FileShare.None);
            _lease.Write(ProtectedData.Protect(id.ToByteArray(), null, DataProtectionScope.CurrentUser));
            _lease.Flush(true);
            foreach (var file in Directory.EnumerateFiles(runtime))
            {
                if (Path.GetExtension(file) is ".dll" or ".exe" or ".json")
                    File.Copy(file, Path.Combine(_folder, Path.GetFileName(file)));
            }
            var shared = Path.Combine(runtime, "shared.runtime");
            if (File.Exists(shared))
            {
                var parent = Directory.GetParent(runtime)!.FullName;
                foreach (string name in File.ReadLines(shared))
                {
                    Package.Require(name.EndsWith(".dll", StringComparison.OrdinalIgnoreCase) &&
                        name.Length < 160 && name.All(c => char.IsAsciiLetterOrDigit(c) || c is '.' or '-' or '_'));
                    File.Copy(Path.Combine(parent, name), Path.Combine(_folder, name));
                }
            }
            string code = Directory.CreateDirectory(Path.Combine(_folder, "package")).FullName;
            package.Materialize(code);
            _job = Sandbox.CreateJob();
            _send = new(PipeDirection.Out, HandleInheritability.Inheritable);
            _receive = new(PipeDirection.In, HandleInheritability.Inheritable);
            _child = Sandbox.Start(_job, _folder, package.Manifest.Entry == "plugin.dll" ? "dll" : "wasm", sid,
                _send.ClientSafePipeHandle.DangerousGetHandle(), _receive.ClientSafePipeHandle.DangerousGetHandle());
            _send.DisposeLocalCopyOfClientHandle();
            _receive.DisposeLocalCopyOfClientHandle();
        }
        catch
        {
            Dispose();
            throw;
        }
        finally { Sandbox.Release(sid); }
    }

    internal PluginReply Exchange(PluginEvent message, CancellationToken token)
    {
        var bytes = JsonSerializer.SerializeToUtf8Bytes(message, PluginProtocol.Json);
        Package.Require(bytes.Length is > 0 and <= PluginProtocol.MaxFrame);
        using var registration = token.Register(() => _job.Dispose());
        try
        {
            Span<byte> header = stackalloc byte[4];
            BinaryPrimitives.WriteInt32LittleEndian(header, bytes.Length);
            _send.Write(header);
            _send.Write(bytes);
            _send.Flush();
            _receive.ReadExactly(header);
            int length = BinaryPrimitives.ReadInt32LittleEndian(header);
            Package.Require(length is > 0 and <= PluginProtocol.MaxFrame);
            var body = new byte[length];
            _receive.ReadExactly(body);
            token.ThrowIfCancellationRequested();
            return JsonSerializer.Deserialize<PluginReply>(body, PluginProtocol.Json) ?? throw new InvalidDataException();
        }
        catch (IOException cause)
        {
            WaitForSingleObject(_child, 150);
            GetExitCodeProcess(_child, out uint exit);
            throw new IOException($"Plugin process stopped ({exit:X8})", cause);
        }
    }

    internal void Stop() => _job?.Dispose();

    public void Dispose()
    {
        if (Interlocked.Exchange(ref _disposed, 1) != 0) return;
        Stop();
        if (_child != null)
        {
            WaitForSingleObject(_child, 1500);
            _child.Dispose();
        }
        _send?.Dispose();
        _receive?.Dispose();
        Sandbox.DeleteAppContainerProfile(_profile);
        _lease?.Dispose();
        try { Directory.Delete(_folder, true); }
        catch (IOException) { }
        catch (UnauthorizedAccessException) { }
    }
}
