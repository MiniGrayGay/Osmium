using System.Diagnostics;
using System.Globalization;
using System.Runtime.InteropServices;
using System.Text;
using System.Text.Json;
using System.Xml;
using System.Xml.Linq;
using Osmium.Core.Helpers;
using Osmium.Core.Models;

namespace Osmium.Core.Services;

internal static partial class NativeCrashHistory
{
    internal sealed record Launch(int Pid, long Started, long Bound, string Release);
    internal sealed record Fault(long At, uint Code, string Module, string Offset, string Release);

    private const string Name = "Osmium.exe";
    private const uint ChannelReverse = 0x201;
    private const uint EventXml = 1;

    [LibraryImport("wevtapi.dll", StringMarshalling = StringMarshalling.Utf16)]
    [DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
    private static partial nint EvtQuery(nint session, string channel, string query, uint flags);

    [LibraryImport("wevtapi.dll")]
    [DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
    private static partial int EvtNext(nint query, uint size, out nint record, uint timeout, uint flags, out uint returned);

    [LibraryImport("wevtapi.dll")]
    [DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
    private static unsafe partial int EvtRender(nint context, nint record, uint flags, uint capacity, char* buffer,
        out uint used, out uint properties);

    [LibraryImport("wevtapi.dll")]
    [DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
    private static partial int EvtClose(nint handle);

    private static byte[] Scope(string owner) => Encoding.ASCII.GetBytes("Osmium.CrashHistory.v1:" + owner);

    internal static Launch? Read(string path, string owner)
    {
        try
        {
            if (!File.Exists(path) || new FileInfo(path).Length is < 1 or > 4096) return null;
            var bytes = DpapiStorageHelper.UnprotectBytes(File.ReadAllBytes(path), Scope(owner));
            return bytes == null ? null : JsonSerializer.Deserialize<Launch>(bytes);
        }
        catch { return null; }
    }

    internal static Launch? Register(string path, string owner)
    {
        if (!string.Equals(Path.GetFileName(Environment.ProcessPath), Name, StringComparison.OrdinalIgnoreCase)) return null;
        var previous = Read(path, owner);
        using var process = Process.GetCurrentProcess();
        var current = new Launch(process.Id, process.StartTime.ToFileTimeUtc(),
            DateTimeOffset.UtcNow.ToUnixTimeSeconds(), AppVersionInfo.Current);
        var encrypted = DpapiStorageHelper.ProtectBytes(JsonSerializer.SerializeToUtf8Bytes(current), Scope(owner),
            "Osmium", false);
        if (encrypted == null) return null;
        DpapiStorageHelper.WriteBytesAtomic(path, encrypted);
        if (previous == null || previous.Started == current.Started || previous.Bound < current.Bound - 604800 ||
            previous.Bound > current.Bound || previous.Started >= current.Started) return null;
        return previous;
    }

    internal static Fault? Find(Launch previous, CancellationToken token)
    {
        var age = Math.Clamp(DateTimeOffset.UtcNow.ToUnixTimeSeconds() - previous.Bound + 2, 1, 604802) * 1000;
        string filter = "*[System[Provider[@Name='Application Error'] and EventID=1000 and TimeCreated[timediff(@SystemTime)<=" +
            age.ToString(CultureInfo.InvariantCulture) + "]] and EventData[Data='Osmium.exe']]";
        var query = EvtQuery(0, "Application", filter, ChannelReverse);
        if (query == 0) return null;
        try
        {
            for (int i = 0; i < 24 && !token.IsCancellationRequested; i++)
            {
                if (EvtNext(query, 1, out var handle, 400, 0, out var found) == 0 || found != 1) break;
                try
                {
                    if (Match(handle, previous) is { } fault) return fault;
                }
                finally { EvtClose(handle); }
            }
        }
        finally { EvtClose(query); }
        return null;
    }

    private static bool Number(string value, out long number)
    {
        var hex = value.StartsWith("0x", StringComparison.OrdinalIgnoreCase);
        return long.TryParse(hex ? value.AsSpan(2) : value.AsSpan(),
            hex ? NumberStyles.HexNumber : NumberStyles.None, CultureInfo.InvariantCulture, out number);
    }

    private static unsafe Fault? Match(nint handle, Launch previous)
    {
        const int capacity = 32768;
        var buffer = new char[capacity];
        fixed (char* ptr = buffer)
        {
            if (EvtRender(0, handle, EventXml, capacity * 2, ptr, out var used, out _) == 0 ||
                used is <= 2 or > capacity * 2) return null;
            using var text = new StringReader(new string(ptr, 0, (int)(used / 2) - 1));
            using var reader = XmlReader.Create(text, new XmlReaderSettings { DtdProcessing = DtdProcessing.Prohibit, XmlResolver = null });
            var root = XElement.Load(reader);
            var ns = root.Name.Namespace;
            var values = root.Element(ns + "EventData")?.Elements(ns + "Data").ToList();
            if (values == null || values.Count < 10) return null;
            string Data(string field, int index) => values.FirstOrDefault(v => (string?)v.Attribute("Name") == field)?.Value
                ?? values[index].Value;
            if (Data("AppName", 0) != Name || !Number(Data("ProcessId", 8), out var pid) || pid != previous.Pid ||
                !Number(Data("ProcessCreationTime", 9), out var birth) || birth != previous.Started) return null;
            string code = Data("ExceptionCode", 6);
            if (code.StartsWith("0x", StringComparison.OrdinalIgnoreCase)) code = code[2..];
            if (!uint.TryParse(code, NumberStyles.HexNumber, CultureInfo.InvariantCulture, out var exception)) return null;
            string? stamp = (string?)root.Element(ns + "System")?.Element(ns + "TimeCreated")?.Attribute("SystemTime");
            if (!DateTimeOffset.TryParse(stamp, CultureInfo.InvariantCulture, DateTimeStyles.AssumeUniversal, out var date)) return null;
            long at = date.ToUnixTimeSeconds();
            if (at < previous.Bound || at > DateTimeOffset.UtcNow.ToUnixTimeSeconds()+60) return null;
            string module = Path.GetFileName(Data("ModuleName", 3));
            if (!module.EndsWith(".dll", StringComparison.OrdinalIgnoreCase) && module != Name) module = "Unknown";
            string offset = Data("FaultingOffset", 7);
            if (offset.StartsWith("0x", StringComparison.OrdinalIgnoreCase)) offset = offset[2..];
            offset = offset.TrimStart('0');
            if (offset.Length > 8 || !offset.All(char.IsAsciiHexDigit)) offset = "";
            return new Fault(at, exception, module, offset, previous.Release);
        }
    }
}
