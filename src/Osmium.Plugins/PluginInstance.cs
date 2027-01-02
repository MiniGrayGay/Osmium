using Osmium.PluginSdk;

namespace Osmium.Plugins;

public sealed class PluginInstance
{
    private const int MaxWorkers = 3;
    private static readonly Lock WorkerGate = new();
    private static readonly HashSet<PluginInstance> Workers = [];
    private long _lastActivity;
    private readonly PluginManager _owner;
    private readonly CancellationTokenSource _stop = new();
    private readonly SemaphoreSlim _busy = new(1);
    private readonly Timer _idle;
    private Worker? _worker;
    private int _failures;
    internal Package Package { get; }
    internal Grant Grant { get; }
    internal NetworkBroker Broker { get; }
    public bool HasBanner => Package.HasBanner;
    public int Size => Package.Size;
    public byte[]? Artwork(bool banner) => Package.Artwork(banner);
    public PluginManifest Manifest => Package.Manifest;
    public PluginIdentity Identity { get; }
    public bool Persistent => _owner.Remembered(this);
    public bool Enabled => Grant.Enabled;
    public bool Active => Enabled && !_stop.IsCancellationRequested && _owner.Allows(this, "run");
    public bool Running => Volatile.Read(ref _worker) != null;
    public int Failures => Volatile.Read(ref _failures);
    public IReadOnlyDictionary<string, string> Settings => Grant.Settings;
    public Transfer[] Transfers => Broker.History;
    public bool Granted(string key) => Grant.Permissions.Contains(key);
    public bool Can(string key) => Granted(key) && Active && _owner.Allows(this, key);

    internal PluginInstance(PluginManager owner, Package package, Grant grant, NetworkBroker? broker = null)
    {
        _owner = owner;
        Package = package;
        Identity = new(Manifest.Id, Manifest.Version, package.Digest);
        Grant = grant;
        Broker = broker ?? new NetworkBroker();
        _failures = grant.Failures;
        _idle = new(_ => ReleaseIdle(), null, Timeout.Infinite, Timeout.Infinite);
    }

    private void ReleaseIdle()
    {
        if (!_busy.Wait(0)) return;
        try { CloseWorker(); }
        finally { _busy.Release(); }
    }

    private void CloseWorker()
    {
        if (Interlocked.Exchange(ref _worker, null) is not { } worker) return;
        try { worker.Dispose(); }
        finally { lock (WorkerGate) Workers.Remove(this); }
    }

    internal void Retire()
    {
        _stop.Cancel();
        _idle.Dispose();
        Volatile.Read(ref _worker)?.Stop();
        _ = Task.Run(async () =>
        {
            await _busy.WaitAsync().ConfigureAwait(false);
            try { CloseWorker(); }
            finally { _busy.Release(); }
        });
    }

    private void ReserveWorker(bool interactive)
    {
        lock (WorkerGate)
        {
            if (Workers.Count >= MaxWorkers && interactive)
            {
                foreach (var other in Workers.OrderBy(p => p._lastActivity).ToArray())
                {
                    other.ReleaseIdle();
                    if (Workers.Count < MaxWorkers) break;
                }
            }
            if (Workers.Count >= MaxWorkers || !Workers.Add(this)) throw new PluginBusyException();
        }
    }

    private PluginReply Execute(PluginEvent input, CancellationToken token)
    {
        token.ThrowIfCancellationRequested();
        if (Manifest.Entry == "none")
        {
            return Manifest.Commands.FirstOrDefault(x => x.Id == input.Command)?.Result ?? new();
        }
        bool starting = _worker == null;
        if (starting)
        {
            ReserveWorker(input.Command != null);
            try { _worker = new Worker(_owner.Runtime, Package); }
            catch { lock (WorkerGate) Workers.Remove(this); throw; }
        }
        _lastActivity = Environment.TickCount64;
        token.ThrowIfCancellationRequested();
        using var timeout = CancellationTokenSource.CreateLinkedTokenSource(token);
        timeout.CancelAfter(starting ? 6000 : 1500);
        var reply = _worker!.Exchange(input, timeout.Token);
        Package.CheckReply(reply);
        return reply;
    }

    private async Task<NetworkReply> Fetch(PluginEvent input, NetworkRequest request, CancellationToken token)
    {
        var endpoint = Manifest.Endpoints.FirstOrDefault(x => x.Id == request.Endpoint);
        if (endpoint == null || !_owner.Online || !Can(Capability.Network(endpoint.Scope)) || !Can("endpoint:" + endpoint.Id) ||
            input.Command == null && !Can(Capability.Background) ||
            endpoint.Method == "POST" && !Can(Capability.Export) ||
            request.Body != null && endpoint.Method != "POST")
            return Broker.Deny(endpoint, request.Endpoint);
        return await Broker.Send(endpoint, request, token).ConfigureAwait(false);
    }

    public async Task<PluginReply?> InvokeAsync(PluginEvent input, CancellationToken cancellation = default)
    {
        if (!Active || cancellation.IsCancellationRequested) return null;
        var command = Manifest.Commands.FirstOrDefault(x => x.Id == input.Command && x.Surface == input.Kind);
        bool accepted = input.Kind switch
        {
            "connected" or "disconnected" => Can(Capability.Session),
            "stats" => Can(Capability.Stats),
            "launcher" => Can(Capability.Launcher) && Manifest.Replaces == Capability.Launcher,
            "page" or "device" or "session" => command != null,
            _ => false
        };
        if (!accepted) return null;
        using var lifetime = CancellationTokenSource.CreateLinkedTokenSource(_stop.Token, cancellation);
        var token = lifetime.Token;
        try
        {
            if (!await _busy.WaitAsync(command == null && input.Kind == "stats" ? 0 : 2000, token).ConfigureAwait(false)) return null;
        }
        catch (OperationCanceledException) { return null; }
        try
        {
            if (!Active) return null;
            _idle.Change(Timeout.Infinite, Timeout.Infinite);
            var message = new PluginEvent(input.Kind)
            {
                Locale = input.Locale,
                Command = command?.Id,
                Settings = Grant.Settings,
                Session = input.Kind is "connected" or "disconnected" or "stats" or "session" ? input.Session : null,
                Stats = input.Kind is "stats" or "session" && Can(Capability.Stats) ? input.Stats : null,
                Device = input.Kind == "device" && Can(Capability.Device) ? input.Device : null,
                Clipboard = input.Kind == "page" && Can(Capability.Paste) ? input.Clipboard : null,
                Apps = input.Kind == "launcher" ? input.Apps : null
            };
            var result = await Task.Run(() => Execute(message, token), token).ConfigureAwait(false);
            if (result.Request is { } request && Active)
            {
                var response = await Fetch(message, request, token).ConfigureAwait(false);
                if (Manifest.Entry != "none")
                    result = await Task.Run(() => Execute(message with { Network = response }, token), token).ConfigureAwait(false);
                else if (response.Status is < 200 or >= 300)
                    return null;
            }
            if (!Active || token.IsCancellationRequested) return null;
            return new PluginReply
            {
                Text = result.Text,
                Overlay = input.Session != null && Can(Capability.Osd) &&
                    (Manifest.Replaces != Capability.Panel || Can(Capability.Panel) && Can(Capability.Stats)) ? result.Overlay : null,
                DeviceNote = input.Kind == "device" && Can(Capability.Note) ? result.DeviceNote : null,
                Clipboard = input.Kind == "page" && Can(Capability.Copy) ? result.Clipboard : null,
                BitrateKbps = input.Kind == "session" && Can(Capability.Quality) ? result.BitrateKbps : null,
                Order = input.Kind == "launcher" && result.Order is { } order && order.Length == message.Apps?.Length &&
                        order.Order().SequenceEqual(Enumerable.Range(0, order.Length)) ? order : null
            };
        }
        catch (PluginBusyException) { return null; }
        catch (Exception e)
        {
            await Task.Run(CloseWorker).ConfigureAwait(false);
            if (!token.IsCancellationRequested)
            {
                System.Diagnostics.Trace.TraceWarning("Plugin {0} failed: {1}", Identity.Id, e.GetType().Name);
                _owner.Failed(this, Interlocked.Increment(ref _failures));
            }
            return null;
        }
        finally
        {
            try
            {
                if (_stop.IsCancellationRequested) CloseWorker();
                else _idle.Change(60_000, Timeout.Infinite);
            }
            catch (ObjectDisposedException) { CloseWorker(); }
            finally { _busy.Release(); }
        }
    }

    private sealed class PluginBusyException : Exception;
}
