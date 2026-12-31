using System.Text;
using System.Security.Cryptography;
using System.Diagnostics;
using System.Text.Json;
using Osmium.Core.Helpers;

namespace Osmium.App.Services;

internal static class ProtocolActivationHandoff
{
    private static readonly byte[] Entropy = Encoding.ASCII.GetBytes("Osmium.ProtocolActivation.v1");
    private const long HandoffTtlSeconds = 180;

    private sealed record HandoffEnvelope(string Uri, long CreatedAtUnixSeconds);

    private static string FilePath
    {
        get
        {
            string data = File.Exists(Path.Combine(AppContext.BaseDirectory, "portable.dat"))
                ? Path.Combine(AppContext.BaseDirectory, "OsmiumData")
                : Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Osmium");
            return Path.Combine(data, "pending_protocol_activation.dat");
        }
    }

    internal static bool Save(Uri uri)
    {
        if (!OsmiumUrlSchema.TryParse(uri, out _)) return false;
        byte[] plain = JsonSerializer.SerializeToUtf8Bytes(new HandoffEnvelope(
            uri.AbsoluteUri, DateTimeOffset.UtcNow.ToUnixTimeSeconds()));
        try
        {
            byte[]? cipher = DpapiStorageHelper.ProtectBytes(plain, Entropy, "Osmium protocol activation", false);
            if (cipher == null) return false;
            DpapiStorageHelper.WriteBytesAtomic(FilePath, cipher);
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
        }
    }

    private static void ReportSaveFailure(Exception error) =>
        Trace.WriteLine($"Protocol activation handoff unavailable: {error.GetType().Name} (0x{error.HResult:X8})");

    internal static Uri? Take()
    {
        string path = FilePath;
        if (!File.Exists(path)) return null;
        string consumedPath = path + ".consumed-" + Guid.NewGuid().ToString("N");
        try
        {
            // Rename first so a concurrent startup cannot consume the same
            // ticket twice.  The consumed name is unique per attempt.
            File.Move(path, consumedPath);
            byte[] cipher = File.ReadAllBytes(consumedPath);
            byte[]? plain = DpapiStorageHelper.UnprotectBytes(cipher, Entropy);
            if (plain == null) return null;
            try
            {
                HandoffEnvelope? envelope = null;
                try
                {
                    envelope = JsonSerializer.Deserialize<HandoffEnvelope>(plain);
                }
                catch (JsonException)
                {
                    // Older builds stored the bare URI.  Fall through to the
                    // timestamped file-mtime compatibility path below.
                }

                if (envelope != null)
                {
                    long age = DateTimeOffset.UtcNow.ToUnixTimeSeconds() - envelope.CreatedAtUnixSeconds;
                    if (age is < 0 or > HandoffTtlSeconds ||
                        !OsmiumUrlSchema.TryGetUri(envelope.Uri, out var uri)) return null;
                    return OsmiumUrlSchema.TryParse(uri, out _) ? uri : null;
                }

                string legacy = Encoding.UTF8.GetString(plain);
                long legacyAge = (long)(DateTime.UtcNow - File.GetLastWriteTimeUtc(consumedPath)).TotalSeconds;
                if (legacyAge is < 0 or > HandoffTtlSeconds ||
                    !OsmiumUrlSchema.TryGetUri(legacy, out var legacyUri)) return null;
                return OsmiumUrlSchema.TryParse(legacyUri, out _) ? legacyUri : null;
            }
            finally
            {
                CryptographicOperations.ZeroMemory(plain);
            }
        }
        catch (IOException)
        {
            return null;
        }
        catch (UnauthorizedAccessException)
        {
            return null;
        }
        catch (CryptographicException)
        {
            return null;
        }
        catch (JsonException)
        {
            return null;
        }
        finally
        {
            DpapiStorageHelper.SecureDeleteFile(consumedPath);
        }
    }

    internal static void Clear() => DpapiStorageHelper.SecureDeleteFile(FilePath);

    internal static void Quarantine()
    {
        string path = FilePath;
        if (!File.Exists(path)) return;
        string rejected = path + ".rejected";
        try
        {
            File.Move(path, rejected, overwrite: true);
        }
        catch (IOException)
        {
            Clear();
        }
        catch (UnauthorizedAccessException)
        {
            Clear();
        }
    }
}
