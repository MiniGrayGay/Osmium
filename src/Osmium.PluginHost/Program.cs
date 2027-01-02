using System.Buffers.Binary;
using System.Text.Json;
using System.Runtime.InteropServices;
using McMaster.NETCore.Plugins;
using Osmium.PluginSdk;
using Wasmtime;

namespace Osmium.PluginHost;

internal static class Program
{
    [DllImport("advapi32.dll", SetLastError = true)]
    private static extern bool GetTokenInformation(nint token, int kind, [Out] byte[] buffer, int size, out int length);

    [DllImport("kernel32.dll")]
    private static extern bool IsProcessInJob(nint process, nint job, out bool result);

    private static int Main(string[] args)
    {
        if (args.Length != 1 || args[0] is not ("dll" or "wasm")) return 1;
        byte[] token = new byte[64];
        if (!OperatingSystem.IsWindows() ||
            !GetTokenInformation(-4, 29, token, token.Length, out _) || BitConverter.ToInt32(token) == 0 ||
            !GetTokenInformation(-4, 30, token, token.Length, out _) || BitConverter.ToInt32(token) != 0 ||
            !IsProcessInJob(-1, 0, out bool inJob) || !inJob) return 3;
        try
        {
            using var input = Console.OpenStandardInput();
            using var output = Console.OpenStandardOutput();
            Console.SetOut(TextWriter.Null);
            Console.SetError(TextWriter.Null);
            var path = Path.Combine(AppContext.BaseDirectory, "package", "plugin." + args[0]);
            if (args[0] == "wasm")
            {
                using var wasm = new WasmPlugin(path);
                Run(input, output, wasm);
            }
            else
            {
                using var loader = PluginLoader.CreateFromAssemblyFile(path, [typeof(IOsmiumPlugin)]);
                var entry = loader.LoadDefaultAssembly().GetExportedTypes()
                    .Single(type => type is { IsClass: true, IsAbstract: false } && typeof(IOsmiumPlugin).IsAssignableFrom(type));
                var plugin = (IOsmiumPlugin)Activator.CreateInstance(entry)!;
                Run(input, output, plugin);
            }
            return 0;
        }
        catch (Exception)
        {
            return 2;
        }
    }

    private static void Run(Stream input, Stream output, IOsmiumPlugin plugin)
    {
        Span<byte> header = stackalloc byte[4];
        var buffer = new byte[PluginProtocol.MaxFrame];
        for (;;)
        {
            input.ReadExactly(header);
            int length = BinaryPrimitives.ReadInt32LittleEndian(header);
            if (length is < 1 or > PluginProtocol.MaxFrame) throw new InvalidDataException();
            input.ReadExactly(buffer.AsSpan(0, length));
            var message = JsonSerializer.Deserialize<PluginEvent>(buffer.AsSpan(0, length), PluginProtocol.Json)!;
            var reply = plugin.Handle(message);
            var bytes = JsonSerializer.SerializeToUtf8Bytes(reply, PluginProtocol.Json);
            if (bytes.Length > buffer.Length) throw new InvalidDataException();
            BinaryPrimitives.WriteInt32LittleEndian(header, bytes.Length);
            output.Write(header);
            output.Write(bytes);
            output.Flush();
        }
    }
}
