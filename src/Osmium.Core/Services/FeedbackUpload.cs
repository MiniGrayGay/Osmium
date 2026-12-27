using System.IO.Compression;
using System.Security.Cryptography;

namespace Osmium.Core.Services;

public sealed class FeedbackSizeException : Exception
{
}

public sealed class FeedbackUpload
{
    internal const int MaxBytes = 10_000_000;
    public bool Mine { get; }
    public string? Ticket { get; internal set; }
    public ReadOnlyMemory<byte> Content { get; }
    internal object Manifest { get; }

    public FeedbackUpload(bool mine) : this(mine, [], [], false) { }

    private FeedbackUpload(bool mine, byte[] bytes, int[] lengths, bool gzip)
    {
        Mine = mine;
        Content = bytes;
        Manifest = new { lengths, sha256 = Convert.ToHexStringLower(SHA256.HashData(bytes)), gzip };
    }

    internal static FeedbackUpload Prepare(bool mine, IReadOnlyList<FeedbackRecord> records)
    {
        if (records.Count == 0) return new FeedbackUpload(mine);
        using var plain = new MemoryStream();
        int[] lengths = new int[records.Count];
        for (int i = 0; i < records.Count; i++)
        {
            var bytes = records[i].ReadSource();
            if (plain.Length + bytes.Length > MaxBytes) throw new FeedbackSizeException();
            lengths[i] = bytes.Length;
            plain.Write(bytes);
        }
        using var compressed = new MemoryStream();
        using (var gzip = new GZipStream(compressed, CompressionLevel.Fastest, true))
            plain.WriteTo(gzip);
        bool useGzip = compressed.Length < plain.Length;
        return new FeedbackUpload(mine, (useGzip ? compressed : plain).ToArray(), lengths, useGzip);
    }
}
