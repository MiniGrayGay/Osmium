using System.Diagnostics;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Osmium.Core.Helpers;

namespace Osmium.App.Services;

internal sealed class ProtocolActivationEntry
{
    internal ProtocolActivationEntry(Uri uri, long createdAtUnixSeconds)
    {
        Uri = uri;
        CreatedAtUnixSeconds = createdAtUnixSeconds;
    }

    internal Uri Uri { get; }
    internal long CreatedAtUnixSeconds { get; }

    public override string ToString() => "ProtocolActivation";
}

internal static class ProtocolActivationHandoff
{
    private static readonly byte[] Entropy = Encoding.ASCII.GetBytes("Osmium.ProtocolActivation.v1");
    private const long HandoffTtlSeconds = 120;
    private const string PendingPrefix = "pending_protocol_activation_";
    private const string LegacyFileName = "pending_protocol_activation.dat";
    private const int MaxPendingFiles = 16;

    private sealed record HandoffEnvelope(string Uri, long CreatedAtUnixSeconds);

    private static string DirectoryPath
    {
        get
        {
            string data = File.Exists(Path.Combine(AppContext.BaseDirectory, "portable.dat"))
                ? Path.Combine(AppContext.BaseDirectory, "OsmiumData")
                : Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Osmium");
            return data;
        }
    }

    private static string LegacyFilePath => Path.Combine(DirectoryPath, LegacyFileName);

    internal static bool Save(Uri uri)
    {
        if (!OsmiumUrlSchema.TryParse(uri, out _)) return false;
        byte[] plain = JsonSerializer.SerializeToUtf8Bytes(new HandoffEnvelope(
            uri.AbsoluteUri, DateTimeOffset.UtcNow.ToUnixTimeSeconds()));
        string? tempPath = null;
        try
        {
            string directory = DirectoryPath;
            Directory.CreateDirectory(directory);
            PruneExpired(directory, reserveSlot: true);
            string target = Path.Combine(directory,
                PendingPrefix + Guid.NewGuid().ToString("N") + ".dat");
            byte[]? cipher = DpapiStorageHelper.ProtectBytes(plain, Entropy, "Osmium protocol activation", false);
            if (cipher == null) return false;
            tempPath = target + ".tmp";
            using (var stream = new FileStream(tempPath, FileMode.CreateNew, FileAccess.Write, FileShare.None))
            {
                stream.Write(cipher, 0, cipher.Length);
                stream.Flush(flushToDisk: true);
            }
            File.Move(tempPath, target, overwrite: false);
            tempPath = null;
            return true;
        }
        catch (IOException error)
        {
            ReportSaveFailure(error);
            return false;
        }
        catch (UnauthorizedAccessException error)
        {
            ReportSaveFailure(error);
            return false;
        }
        catch (CryptographicException error)
        {
            ReportSaveFailure(error);
            return false;
        }
        catch (InvalidOperationException error)
        {
            ReportSaveFailure(error);
            return false;
        }
        finally
        {
            CryptographicOperations.ZeroMemory(plain);
            if (tempPath != null) DeleteHandoff(tempPath);
        }
    }

    private static void DeleteHandoff(string path)
    {
        try { File.Delete(path); }
        catch (IOException) { }
        catch (UnauthorizedAccessException) { }
    }

    private static void ReportSaveFailure(Exception error) =>
        Trace.WriteLine($"Protocol activation handoff unavailable: {error.GetType().Name} (0x{error.HResult:X8})");

    private static List<string> PendingFiles(string directory)
    {
        var files = new List<string>();
        if (!Directory.Exists(directory)) return files;
        try
        {
            foreach (string path in Directory.EnumerateFiles(directory, PendingPrefix + "*.dat"))
            {
                files.Add(path);
            }
            string legacy = Path.Combine(directory, LegacyFileName);
            if (File.Exists(legacy)) files.Add(legacy);
            files.Sort((left, right) =>
            {
                int order = File.GetLastWriteTimeUtc(left).CompareTo(File.GetLastWriteTimeUtc(right));
                return order != 0 ? order : string.CompareOrdinal(left, right);
            });
        }
        catch (IOException)
        {
        }
        catch (UnauthorizedAccessException)
        {
        }
        return files;
    }

    private static void PruneExpired(string directory, bool reserveSlot = false)
    {
        var files = PendingFiles(directory);
        var limit = reserveSlot ? MaxPendingFiles - 1 : MaxPendingFiles;
        if (files.Count > limit)
        {
            foreach (string path in files.Take(files.Count - limit))
            {
                DeleteHandoff(path);
            }
            files = PendingFiles(directory);
        }
        foreach (string path in files)
        {
            if (!TryRead(path, out var entry) || entry == null)
            {
                DeleteHandoff(path);
            }
        }
    }

    private static bool TryRead(string path, out ProtocolActivationEntry? entry)
    {
        entry = null;
        try
        {
            using var stream = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read);
            if (stream.Length is <= 0 or > 16384) return true;
            byte[] cipher = new byte[(int)stream.Length];
            stream.ReadExactly(cipher);
            byte[]? plain = DpapiStorageHelper.UnprotectBytes(cipher, Entropy);
            if (plain == null) return true;
            try
            {
                HandoffEnvelope? envelope = null;
                try
                {
                    envelope = JsonSerializer.Deserialize<HandoffEnvelope>(plain);
                }
                catch (JsonException)
                {
                }

                long created;
                string? rawUri;
                if (envelope != null)
                {
                    rawUri = envelope.Uri;
                    created = envelope.CreatedAtUnixSeconds;
                }
                else
                {
                    // Legacy single-file handoffs stored the bare URI and used
                    // the file mtime for expiry.
                    rawUri = Encoding.UTF8.GetString(plain);
                    created = new DateTimeOffset(File.GetLastWriteTimeUtc(path)).ToUnixTimeSeconds();
                }

                long age = DateTimeOffset.UtcNow.ToUnixTimeSeconds() - created;
                if (age is < 0 or >= HandoffTtlSeconds ||
                    string.IsNullOrWhiteSpace(rawUri) ||
                    !OsmiumUrlSchema.TryGetUri(rawUri, out var uri) ||
                    !OsmiumUrlSchema.TryParse(uri, out _))
                {
                    return true;
                }
                entry = new ProtocolActivationEntry(uri, created);
                return true;
            }
            finally
            {
                CryptographicOperations.ZeroMemory(plain);
            }
        }
        catch (IOException)
        {
            return false;
        }
        catch (UnauthorizedAccessException)
        {
            return false;
        }
        catch (CryptographicException)
        {
            return true;
        }
        catch (JsonException)
        {
            return true;
        }
    }

    internal static ProtocolActivationEntry? Peek()
    {
        string directory = DirectoryPath;
        PruneExpired(directory);
        foreach (string path in PendingFiles(directory))
        {
            if (TryRead(path, out var entry) && entry != null) return entry;
        }
        return null;
    }

    internal static ProtocolActivationEntry? Take()
    {
        string directory = DirectoryPath;
        PruneExpired(directory);
        foreach (string path in PendingFiles(directory))
        {
            string consumed = path + ".consumed-" + Guid.NewGuid().ToString("N");
            try
            {
                // Rename first so concurrent activations cannot route the same
                // ticket twice. The consumed name is unique per attempt.
                File.Move(path, consumed);
            }
            catch (IOException)
            {
                continue;
            }
            catch (UnauthorizedAccessException)
            {
                continue;
            }
            try
            {
                if (TryRead(consumed, out var entry) && entry != null) return entry;
            }
            finally
            {
                DeleteHandoff(consumed);
            }
        }
        return null;
    }

    internal static void Remove(Uri uri)
    {
        string directory = DirectoryPath;
        string target = uri.AbsoluteUri;
        foreach (string path in PendingFiles(directory))
        {
            if (TryRead(path, out var entry) && entry != null &&
                string.Equals(entry.Uri.AbsoluteUri, target, StringComparison.Ordinal))
            {
                DeleteHandoff(path);
            }
        }
    }

    internal static void Clear()
    {
        string directory = DirectoryPath;
        if (!Directory.Exists(directory)) return;
        try
        {
            foreach (string path in Directory.EnumerateFiles(directory, "pending_protocol_activation*"))
            {
                DeleteHandoff(path);
            }
        }
        catch (IOException)
        {
        }
        catch (UnauthorizedAccessException)
        {
        }
    }
}
