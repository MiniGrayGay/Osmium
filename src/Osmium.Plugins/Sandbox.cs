using System.ComponentModel;
using System.Runtime.InteropServices;
using Microsoft.Win32.SafeHandles;

namespace Osmium.Plugins;

internal static unsafe class Sandbox
{
    private const int HandleList = 0x20002, Mitigation = 0x20007, Capabilities = 0x20009,
        JobList = 0x2000D, Restricted = 0x2000F;

    [StructLayout(LayoutKind.Sequential)]
    private struct Startup
    {
        public uint Size;
        public nint Reserved, Desktop, Title;
        public uint X, Y, Width, Height, Columns, Rows, Color, Flags;
        public ushort Show, Padding;
        public nint Reserved2, Input, Output, Error, Attributes;
    }

    [StructLayout(LayoutKind.Sequential)]
    private struct Child
    {
        public nint Process, Thread;
        public uint ProcessId, ThreadId;
    }

    [StructLayout(LayoutKind.Sequential)]
    private struct Limits
    {
        public long ProcessTime, JobTime;
        public uint Flags;
        public nuint Minimum, Maximum;
        public uint ActiveProcesses;
        public nuint Affinity;
        public uint Priority, Scheduling;
        public fixed ulong Io[6];
        public nuint Memory, JobMemory, PeakMemory, PeakJobMemory;
    }

    [StructLayout(LayoutKind.Sequential)]
    private struct Security
    {
        public nint Sid, Grants;
        public uint Count, Reserved;
    }

    [DllImport("userenv.dll", CharSet = CharSet.Unicode, ExactSpelling = true)]
    private static extern int CreateAppContainerProfile(string name, string displayName, string description, nint capabilities, uint count, out nint sid);
    [DllImport("userenv.dll", CharSet = CharSet.Unicode, ExactSpelling = true)]
    internal static extern int DeleteAppContainerProfile(string name);
    [DllImport("advapi32.dll")]
    private static extern nint FreeSid(nint sid);
    [DllImport("kernel32.dll", SetLastError = true)]
    private static extern SafeFileHandle CreateJobObjectW(nint attributes, nint name);
    [DllImport("kernel32.dll", SetLastError = true)]
    private static extern bool SetInformationJobObject(SafeFileHandle job, int kind, void* data, uint size);
    [DllImport("kernel32.dll", SetLastError = true)]
    private static extern bool InitializeProcThreadAttributeList(nint list, int count, int flags, ref nuint size);
    [DllImport("kernel32.dll", SetLastError = true)]
    private static extern bool UpdateProcThreadAttribute(nint list, int flags, nint attribute, void* data, nuint size, nint old, nint length);
    [DllImport("kernel32.dll")]
    private static extern void DeleteProcThreadAttributeList(nint list);
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true, ExactSpelling = true)]
    private static extern bool CreateProcessW(string application, char* command, nint processSecurity, nint threadSecurity,
        bool inherit, uint flags, string environment, string directory, ref Startup startup, out Child child);

    internal static nint NewSid(string profile)
    {
        Marshal.ThrowExceptionForHR(CreateAppContainerProfile(profile, profile, profile, 0, 0, out nint sid));
        return sid;
    }

    internal static void Release(nint sid) => FreeSid(sid);

    private static void Check(bool success)
    {
        if (!success) throw new Win32Exception(Marshal.GetLastWin32Error());
    }

    internal static SafeFileHandle CreateJob()
    {
        var job = CreateJobObjectW(0, 0);
        try
        {
            Check(!job.IsInvalid);
            var limits = new Limits { Flags = 0x2108, ActiveProcesses = 1, Memory = 256 * 1024 * 1024 };
            Check(SetInformationJobObject(job, 9, &limits, (uint)sizeof(Limits)));
            uint restrictions = 0xff;
            Check(SetInformationJobObject(job, 4, &restrictions, sizeof(uint)));
            uint* rate = stackalloc uint[] { 5, 500 };
            Check(SetInformationJobObject(job, 15, rate, 2 * sizeof(uint)));
            return job;
        }
        catch
        {
            job.Dispose();
            throw;
        }
    }

    internal static SafeFileHandle Start(SafeFileHandle job, string folder, string mode, nint sid, nint input, nint output)
    {
        nuint size = 0;
        InitializeProcThreadAttributeList(0, 5, 0, ref size);
        if (size is 0 or > 65536) throw new InvalidOperationException();
        var list = Marshal.AllocHGlobal((int)size);
        bool initialized = false;
        try
        {
            Check(initialized = InitializeProcThreadAttributeList(list, 5, 0, ref size));
            var security = new Security { Sid = sid };
            var jobHandle = job.DangerousGetHandle();
            nint* handles = stackalloc nint[] { input, output };
            uint restricted = 1;
            ulong mitigations = 1UL << 32;
            Check(UpdateProcThreadAttribute(list, 0, HandleList, handles, (nuint)(2 * sizeof(nint)), 0, 0));
            Check(UpdateProcThreadAttribute(list, 0, Capabilities, &security, (nuint)sizeof(Security), 0, 0));
            Check(UpdateProcThreadAttribute(list, 0, Restricted, &restricted, sizeof(uint), 0, 0));
            Check(UpdateProcThreadAttribute(list, 0, Mitigation, &mitigations, sizeof(ulong), 0, 0));
            Check(UpdateProcThreadAttribute(list, 0, JobList, &jobHandle, (nuint)sizeof(nint), 0, 0));
            var startup = new Startup { Size = (uint)sizeof(Startup), Flags = 0x100, Input = input, Output = output,
                Error = output, Attributes = list };
            string root = Environment.GetFolderPath(Environment.SpecialFolder.Windows);
            string environment = string.Join('\0', new[]
            {
                "APPDATA=" + Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
                "DOTNET_EnableDiagnostics=0",
                "LOCALAPPDATA=" + Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
                "SystemRoot=" + root, "TEMP=" + Path.GetTempPath(), "TMP=" + Path.GetTempPath(),
                "USERPROFILE=" + Environment.GetFolderPath(Environment.SpecialFolder.UserProfile), "WINDIR=" + root
            }) + "\0\0";
            string exe = Path.Combine(folder, "Osmium.PluginHost.exe");
            fixed (char* args = ("\"Osmium.PluginHost.exe\" " + mode + "\0").ToCharArray())
            {
                Check(CreateProcessW(exe, args, 0, 0, true, 0x08080400, environment, folder, ref startup, out var child));
                using var thread = new SafeFileHandle(child.Thread, true);
                return new SafeFileHandle(child.Process, true);
            }
        }
        finally
        {
            GC.KeepAlive(job);
            if (initialized) DeleteProcThreadAttributeList(list);
            Marshal.FreeHGlobal(list);
        }
    }
}
