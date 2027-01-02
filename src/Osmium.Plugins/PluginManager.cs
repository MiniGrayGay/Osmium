using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Osmium.PluginSdk;

namespace Osmium.Plugins;

public sealed record PluginIdentity(string Id, string Version, string Sha256);
public sealed record CatalogItem(PluginIdentity Identity, string Name, string Publisher, int ApiVersion, long Bytes);

public interface IPluginCatalog
{
    Task<IReadOnlyList<CatalogItem>> SearchAsync(string query, int page, CancellationToken token);
    Task<Stream> DownloadAsync(PluginIdentity identity, CancellationToken token);
}

public interface IPluginPolicy
{
    event Action Changed;
    bool Allows(PluginIdentity identity, string capability);
}

internal sealed record Grant(string Digest, bool Enabled, string[] Permissions, Dictionary<string, string> Settings, int Failures = 0);
internal sealed record Preferences(bool Online, Dictionary<string, Grant> Installed);

public sealed class PluginManager : IDisposable
{
    private const int MaxStorage = 64 * 1024 * 1024;
    private readonly Lock _gate = new();
    private readonly string _folder;
    private readonly byte[] _entropy;
    private readonly string _settingsFile;
    private readonly IPluginPolicy? _policy;
    private readonly Func<bool> _unlocked;
    private readonly Dictionary<string, PluginInstance> _plugins = new();
    private Preferences _preferences = new(false, []);
    internal readonly string Runtime;
    private bool _disposed;
    private bool _online;
    public event Action? Changed;
    public bool SafeMode { get; }
    public bool Online { get { lock (_gate) return _online; } }
    public PluginInstance[] Installed { get { lock (_gate) return _plugins.Values.ToArray(); } }

    public PluginManager(string storage, string runtime, string account, string origin, Func<bool> unlocked,
        bool safeMode = false, IPluginPolicy? policy = null)
    {
        _unlocked = unlocked;
        _policy = policy;
        Worker.Recover();
        Runtime = runtime;
        SafeMode = safeMode;
        _entropy = SHA256.HashData(Encoding.UTF8.GetBytes("osmium.plugins.1\0" + origin + "\0" + account));
        _folder = Path.Combine(storage, Convert.ToHexStringLower(_entropy));
        _settingsFile = Path.Combine(_folder, "plugins.dat");
        if (File.Exists(_settingsFile))
        {
            try
            {
                Package.Require(new FileInfo(_settingsFile).Length <= 2 * 1024 * 1024);
                byte[] json = ProtectedData.Unprotect(File.ReadAllBytes(_settingsFile), _entropy, DataProtectionScope.CurrentUser);
                _preferences = JsonSerializer.Deserialize<Preferences>(json, PluginProtocol.Json) ?? throw new InvalidDataException();
                _online = _preferences.Online;
                int stored = 0;
                foreach (var (id, grant) in _preferences.Installed.Take(32))
                {
                    if (!IsDigest(grant.Digest)) continue;
                    try
                    {
                        var package = Package.Open(FilePath(grant.Digest));
                        if (package.Digest != grant.Digest || package.Manifest.Id != id) continue;
                        if (stored + package.Size > MaxStorage) continue;
                        stored += package.Size;
                        _plugins[id] = new(this, package, grant);
                    }
                    catch (Exception e) { Report(e); }
                }
            }
            catch (Exception e)
            {
                Report(e);
                _preferences = new(false, []);
                _plugins.Clear();
                _online = false;
            }
        }
        if (_policy != null) _policy.Changed += Refresh;
    }

    private static void Report(Exception e) => System.Diagnostics.Trace.TraceWarning("Plugin storage: {0}", e.GetType().Name);
    private static bool IsDigest(string value) => value is { Length: 64 } && value.All(char.IsAsciiHexDigit);
    private string FilePath(string digest) => Path.Combine(_folder, digest + ".osplugin");
    private void Save(Preferences preferences)
    {
        Directory.CreateDirectory(_folder);
        byte[] json = JsonSerializer.SerializeToUtf8Bytes(preferences, PluginProtocol.Json);
        byte[] data = ProtectedData.Protect(json, _entropy, DataProtectionScope.CurrentUser);
        Package.Require(data.Length <= 2 * 1024 * 1024);
        Write(_settingsFile, output => output.Write(data));
        _preferences = preferences;
    }

    private static void Write(string path, Action<Stream> write)
    {
        string temp = path + "." + Guid.NewGuid().ToString("N");
        try
        {
            using (var file = new FileStream(temp, FileMode.CreateNew, FileAccess.Write, FileShare.None))
            {
                write(file);
                file.Flush(true);
            }
            File.Move(temp, path, true);
        }
        finally { File.Delete(temp); }
    }

    private void Check(PluginInstance? current = null, bool revoking = false)
    {
        ObjectDisposedException.ThrowIf(_disposed, this);
        if (!revoking && !_unlocked()) throw new UnauthorizedAccessException();
        if (current != null && _plugins.GetValueOrDefault(current.Identity.Id) != current)
            throw new InvalidOperationException();
    }

    internal bool Allows(PluginInstance plugin, string capability)
    {
        lock (_gate)
        {
            if (_disposed || SafeMode || !plugin.Enabled || _plugins.GetValueOrDefault(plugin.Identity.Id) != plugin) return false;
            try { return _unlocked() && (_policy?.Allows(plugin.Identity, capability) ?? true); }
            catch (Exception) { return false; }
        }
    }

    internal bool Remembered(PluginInstance plugin)
    {
        lock (_gate) return _preferences.Installed.GetValueOrDefault(plugin.Identity.Id)?.Enabled == true;
    }

    public PluginInstance Install(Package package) => Install(package, null, false);

    public PluginInstance InstallChecked(Package package, PluginInstance? expected) => Install(package, expected, true);

    private PluginInstance Install(Package package, PluginInstance? expected, bool checkVersion)
    {
        PluginInstance result;
        lock (_gate)
        {
            Check();
            package = Package.ReadPackageCopy(package);
            var m = package.Manifest;
            var old = _plugins.GetValueOrDefault(m.Id);
            if (checkVersion && (old != expected || old != null && Version.Parse(m.Version) <= Version.Parse(old.Identity.Version)))
                throw new InvalidOperationException();
            Package.Require(old != null || _plugins.Count < 32);
            Package.Require(_plugins.Values.Where(p => p != old).Sum(p => p.Package.Size) + package.Size <= MaxStorage);
            var identity = new PluginIdentity(m.Id, m.Version, package.Digest);
            if (_policy?.Allows(identity, "install") == false) throw new UnauthorizedAccessException();
            var grant = new Grant(package.Digest, false, [], m.Settings.ToDictionary(x => x.Id, x => x.Default));
            Directory.CreateDirectory(_folder);
            Write(FilePath(package.Digest), package.WriteTo);
            Save(new(_online, new(_preferences.Installed) { [m.Id] = grant }));
            old?.Retire();
            _plugins[m.Id] = result = new(this, package, grant);
            if (old != null && old.Identity.Sha256 != package.Digest) Delete(old);
        }
        Changed?.Invoke();
        return result;
    }

    public void Remove(PluginInstance plugin)
    {
        lock (_gate)
        {
            Check(plugin);
            var next = new Dictionary<string, Grant>(_preferences.Installed);
            next.Remove(plugin.Identity.Id);
            Save(new(_online, next));
            _plugins.Remove(plugin.Identity.Id);
            plugin.Retire();
            Delete(plugin);
        }
        Changed?.Invoke();
    }

    private void Delete(PluginInstance plugin)
    {
        try { File.Delete(FilePath(plugin.Identity.Sha256)); }
        catch (IOException e) { Report(e); }
        catch (UnauthorizedAccessException e) { Report(e); }
    }

    public PluginInstance Apply(PluginInstance plugin, bool enabled, IEnumerable<string> permissions,
        IReadOnlyDictionary<string, string> settings, bool remember = true)
    {
        lock (_gate)
        {
            Check(plugin, !enabled);
            var m = plugin.Manifest;
            string[] requested = enabled ? permissions.Distinct().ToArray() : [];
            Package.Require(requested.All(x => m.Permissions.Contains(x) || m.Endpoints.Any(e => x == "endpoint:" + e.Id)));
            Package.Require(settings.Count == m.Settings.Length && m.Settings.All(x =>
                settings.TryGetValue(x.Id, out var value) && Package.ValidValue(x, value)));
            if (enabled && (SafeMode || _policy?.Allows(plugin.Identity, "run") == false))
                throw new UnauthorizedAccessException();
            var grant = new Grant(plugin.Identity.Sha256, enabled, requested, settings.ToDictionary());
            var next = new Dictionary<string, Grant>(_preferences.Installed)
            {
                [m.Id] = remember ? grant : grant with { Enabled = false, Permissions = [] }
            };
            var replaced = enabled && m.Replaces != null && requested.Contains(m.Replaces)
                ? _plugins.Values.Where(p => p.Enabled && p != plugin && p.Manifest.Replaces == m.Replaces).ToArray() : [];
            foreach (var prior in replaced) next[prior.Identity.Id] = next[prior.Identity.Id] with { Enabled = false };
            try { Save(new(_online, next)); }
            catch
            {
                if (!enabled) Swap(plugin, grant);
                throw;
            }
            foreach (var prior in replaced) Swap(prior, next[prior.Identity.Id]);
            plugin = Swap(plugin, grant);
        }
        Changed?.Invoke();
        return plugin;
    }

    public void Configure(PluginInstance plugin, IReadOnlyDictionary<string, string> settings)
    {
        lock (_gate)
        {
            Check(plugin);
            var manifest = plugin.Manifest;
            Package.Require(settings.Count == manifest.Settings.Length && manifest.Settings.All(x =>
                settings.TryGetValue(x.Id, out var value) && Package.ValidValue(x, value)));
            var updated = settings.ToDictionary();
            var prior = _preferences.Installed[manifest.Id];
            Save(new(_online, new(_preferences.Installed) { [manifest.Id] = prior with { Settings = updated } }));
            Swap(plugin, plugin.Grant with { Settings = updated });
        }
        Changed?.Invoke();
    }

    private PluginInstance Swap(PluginInstance plugin, Grant grant)
    {
        plugin.Retire();
        return _plugins[plugin.Identity.Id] = new(this, plugin.Package, grant, plugin.Broker);
    }

    public void SetOnline(bool enabled)
    {
        lock (_gate)
        {
            Check(revoking: !enabled);
            if (enabled && SafeMode) throw new UnauthorizedAccessException();
            if (!enabled) _online = false;
            try
            {
                Save(_preferences with { Online = enabled });
                _online = enabled;
            }
            finally { ResetInstances(); }
        }
        Changed?.Invoke();
    }

    public void Refresh()
    {
        lock (_gate)
        {
            if (_disposed) return;
            ResetInstances();
        }
        Changed?.Invoke();
    }

    private void ResetInstances()
    {
        foreach (var plugin in _plugins.Values.ToArray()) Swap(plugin, plugin.Grant with { Failures = plugin.Failures });
    }

    internal void Failed(PluginInstance plugin, int count)
    {
        lock (_gate)
        {
            if (_disposed || _plugins.GetValueOrDefault(plugin.Identity.Id) != plugin) return;
            var grant = _preferences.Installed[plugin.Identity.Id];
            bool disable = count >= 3;
            var saved = grant with { Enabled = grant.Enabled && !disable, Failures = count };
            if (disable) Swap(plugin, saved);
            try { Save(new(_online, new(_preferences.Installed) { [plugin.Identity.Id] = saved })); }
            catch (Exception e) { Report(e); }
        }
        Changed?.Invoke();
    }

    public void Dispose()
    {
        lock (_gate)
        {
            if (_disposed) return;
            _disposed = true;
            if (_policy != null) _policy.Changed -= Refresh;
            foreach (var p in _plugins.Values) p.Retire();
            _plugins.Clear();
            Changed = null;
        }
    }
}
