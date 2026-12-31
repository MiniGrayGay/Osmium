using System.Text;
using System.Security.Cryptography;
using System.Diagnostics;
using Osmium.Core.Helpers;

namespace Osmium.App.Services;

internal static class ProtocolActivationHandoff
{
    private static readonly byte[] Entropy = Encoding.ASCII.GetBytes("Osmium.ProtocolActivation.v1");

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
        byte[] plain = Encoding.UTF8.GetBytes(uri.AbsoluteUri);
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
        try
        {
            byte[] cipher = File.ReadAllBytes(path);
            byte[]? plain = DpapiStorageHelper.UnprotectBytes(cipher, Entropy);
            if (plain == null) return null;
            try
            {
                string text = Encoding.UTF8.GetString(plain);
                return OsmiumUrlSchema.TryGetUri(text, out var uri) &&
                       OsmiumUrlSchema.TryParse(uri, out _) ? uri : null;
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
        finally
        {
            DpapiStorageHelper.SecureDeleteFile(path);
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
