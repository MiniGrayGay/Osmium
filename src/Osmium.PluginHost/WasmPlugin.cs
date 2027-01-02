using System.Text.Json;
using Osmium.PluginSdk;
using Wasmtime;

namespace Osmium.PluginHost;

internal sealed class WasmPlugin : IOsmiumPlugin, IDisposable
{
    private const ulong Budget = 10_000_000;
    private readonly Engine _engine;
    private readonly Module _module;
    private readonly Linker _linker;
    private readonly Store _store;
    private readonly Memory _memory;
    private readonly Func<int, int, long> _handle;
    private readonly int _input;

    public WasmPlugin(string file)
    {
        using var config = new Config().WithFuelConsumption(true).WithWasmThreads(false);
        _engine = new Engine(config);
        _module = Module.FromBytes(_engine, "plugin", File.ReadAllBytes(file));
        if (_module.Imports.Count != 0) throw new InvalidDataException();
        _store = new Store(_engine) { Fuel = Budget };
        _store.SetLimits(memorySize: 64L << 20, tableElements: 8192, instances: 1, tables: 2, memories: 1);
        _linker = new Linker(_engine);
        var instance = _linker.Instantiate(_store, _module);
        _memory = instance.GetMemory("memory") ?? throw new InvalidDataException();
        var allocate = instance.GetFunction<int, int>("osmium_alloc") ?? throw new InvalidDataException();
        _input = allocate(PluginProtocol.MaxFrame);
        _handle = instance.GetFunction<int, int, long>("osmium_handle") ?? throw new InvalidDataException();
    }

    public PluginReply Handle(PluginEvent input)
    {
        _store.Fuel = Budget;
        var bytes = JsonSerializer.SerializeToUtf8Bytes(input, PluginProtocol.Json);
        if (bytes.Length > PluginProtocol.MaxFrame) throw new InvalidDataException();
        bytes.CopyTo(_memory.GetSpan(_input, bytes.Length));
        long result = _handle(_input, bytes.Length);
        int length = (int)result;
        if (length is < 1 or > PluginProtocol.MaxFrame) throw new InvalidDataException();
        return JsonSerializer.Deserialize<PluginReply>(_memory.GetSpan(result >> 32, length), PluginProtocol.Json)
            ?? throw new InvalidDataException();
    }

    public void Dispose()
    {
        _store.Dispose();
        _linker.Dispose();
        _module.Dispose();
        _engine.Dispose();
    }
}
