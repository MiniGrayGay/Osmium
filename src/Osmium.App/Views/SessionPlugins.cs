using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Osmium.App.Helpers;
using Osmium.App.Services;
using Osmium.Core.Interop;
using Osmium.Core.Models;
using Osmium.Plugins;
using Osmium.PluginSdk;

namespace Osmium.App.Views;

internal static class PluginMenus
{
    internal static void Populate(MenuFlyoutSubItem target, string surface,
        Func<PluginInstance, PluginCommand, Task> invoke)
    {
        target.Text = PluginUi.L("Title");
        target.Items.Clear();
        foreach (var plugin in App.MainWindowInstance?.Plugins?.Installed ?? [])
        {
            if (!plugin.Active) continue;
            var manifest = plugin.Manifest;
            foreach (var command in manifest.Commands.Where(c => c.Surface == surface))
            {
                var item = new MenuFlyoutItem
                {
                    Text = manifest.Label(LocalizationService.ActiveLanguage, manifest.Name) + " - " +
                        manifest.Label(LocalizationService.ActiveLanguage, command.Label)
                };
                item.Click += async (_, _) =>
                {
                    try
                    {
                        if (plugin.Active) await invoke(plugin, command);
                    }
                    catch (Exception e) { App.Engine.Logging.Warn($"Plugin menu failed: {e.GetType().Name}"); }
                };
                target.Items.Add(item);
            }
        }
        target.Visibility = target.Items.Count == 0 ? Visibility.Collapsed : Visibility.Visible;
    }

    internal static async Task Show(FrameworkElement owner, PluginInstance plugin, string? message)
    {
        if (owner.XamlRoot == null || !plugin.Active) return;
        var dialog = new ContentDialog
        {
            Title = PluginUi.Text(PluginUi.L("Title") + " - " + plugin.Identity.Id, 18),
            Content = new ScrollViewer { Content = PluginUi.Text(message ?? PluginUi.L("Failed")), MaxHeight = 320 },
            XamlRoot = owner.XamlRoot, RequestedTheme = owner.ActualTheme, CloseButtonText = LocalizationService.GetString("Dialog_Close")
        };
        await dialog.ShowAsync();
    }
}

public sealed partial class PeerDevicePage
{
    private void PopulateDevicePlugins() => PluginMenus.Populate(DevicePlugins, "device", async (plugin, command) =>
    {
        string target = _targetDeviceId;
        var account = App.Engine.AccountService;
        if (account.FindPeerDevice(target) is not { } device) return;
        var reply = await plugin.InvokeAsync(new("device")
        {
            Command = command.Id,
            Locale = LocalizationService.ActiveLanguage,
            Device = new(device.DeviceName, device.IsOnline, device.Note)
        });
        bool Current() => IsLoaded && target == _targetDeviceId && plugin.Can(Capability.Note);
        if (!IsLoaded || target != _targetDeviceId || !plugin.Active || XamlRoot == null) return;
        if (reply?.DeviceNote is { } note && Current() && account.FindPeerDevice(target) is { } latest)
            await DeviceAnnotationDialogHelper.ShowAsync(XamlRoot, ActualTheme, latest, note, Current);
        else await PluginMenus.Show(this, plugin, reply?.Text);
    });
}

public sealed partial class QuickLaunchPage
{
    private int _pluginGridRevision;

    private async void ApplyPluginOrder(QuickLaunchAppDto[] items, int revision)
    {
        try
        {
            if (items.Length is < 2 or > 256 || App.MainWindowInstance?.Plugins is not { } manager) return;
            var plugin = manager.Installed.FirstOrDefault(p => p.Manifest.Replaces == Capability.Launcher && p.Can(Capability.Launcher));
            if (plugin == null) return;
            var reply = await plugin.InvokeAsync(new("launcher")
            {
                Locale = LocalizationService.ActiveLanguage,
                Apps = items.Select(a => a.Name).ToArray()
            });
            if (!IsLoaded || revision != _pluginGridRevision || !plugin.Can(Capability.Launcher) ||
                reply?.Order is not { } order || AppsGridView.Items.Count != items.Length) return;
            var tiles = AppsGridView.Items.ToArray();
            AppsGridView.Items.Clear();
            foreach (int index in order) AppsGridView.Items.Add(tiles[index]);
        }
        catch (Exception e) { App.Engine.Logging.Warn($"Plugin order failed: {e.GetType().Name}"); }
    }
}

public sealed partial class RemoteSessionWindow
{
    private readonly string _pluginSession = Guid.NewGuid().ToString("N");
    private readonly Dictionary<PluginInstance, string> _pluginLabels = [];
    private readonly HashSet<PluginInstance> _notifiedPlugins = [];
    private CancellationTokenSource? _pluginLifetime;
    private long _lastPluginSample;
    private (string Account, string Server, long Generation) _sessionPluginScope;
    private bool SamePluginScope => _sessionPluginScope == MainWindow.ActivePluginScope();

    private void StartSessionPlugins()
    {
        if (_pluginLifetime != null || App.MainWindowInstance == null) return;
        _sessionPluginScope = MainWindow.ActivePluginScope();
        _pluginLifetime = new();
        App.MainWindowInstance.PluginsChanged += UpdateSessionPlugins;
        UpdateSessionPlugins();
    }

    private void UpdateSessionPlugins()
    {
        if (_pluginLifetime == null) return;
        foreach (var plugin in _pluginLabels.Keys.Where(p => !p.Can(Capability.Osd)).ToArray()) _pluginLabels.Remove(plugin);
        _notifiedPlugins.RemoveWhere(p => !p.Active);
        RefreshPluginOverlay();
        if (!SamePluginScope) return;
        foreach (var plugin in App.MainWindowInstance?.Plugins?.Installed ?? [])
            if (plugin.Can(Capability.Session) && _notifiedPlugins.Add(plugin)) PublishPluginEvent(plugin, "connected", null);
    }

    private void StopSessionPlugins()
    {
        if (_pluginLifetime == null) return;
        if (App.MainWindowInstance != null) App.MainWindowInstance.PluginsChanged -= UpdateSessionPlugins;
        _pluginLifetime.Cancel();
        _pluginLifetime.Dispose();
        _pluginLifetime = null;
        foreach (var plugin in _notifiedPlugins)
            if (SamePluginScope && plugin.Can(Capability.Session))
                _ = plugin.InvokeAsync(new("disconnected") { Locale = LocalizationService.ActiveLanguage, Session = _pluginSession });
        _notifiedPlugins.Clear();
        _pluginLabels.Clear();
        if (!_isClosed) RefreshPluginOverlay();
    }

    private void SampleSessionPlugins(in OsmiumClientStats stats)
    {
        long now = Environment.TickCount64;
        if (_pluginLifetime == null || now - _lastPluginSample < 500 || !SamePluginScope) return;
        _lastPluginSample = now;
        foreach (var plugin in App.MainWindowInstance?.Plugins?.Installed ?? [])
            if (plugin.Can(Capability.Stats))
                PublishPluginEvent(plugin, "stats", new(stats.RttMs, stats.BitrateMbps, stats.PacketLossPercent, stats.TransportRoute));
    }

    private async void PublishPluginEvent(PluginInstance plugin, string kind, SessionSample? stats)
    {
        try
        {
            if (_pluginLifetime == null) return;
            var result = await plugin.InvokeAsync(new(kind)
            {
                Locale = LocalizationService.ActiveLanguage, Session = _pluginSession, Stats = stats
            }, _pluginLifetime.Token);
            if (_pluginLifetime == null || !SamePluginScope) return;
            if (result?.Overlay is { } overlay) SetPluginOverlay(plugin, overlay);
            else if (kind == "stats" && (result != null || !plugin.Running) && _pluginLabels.Remove(plugin)) RefreshPluginOverlay();
        }
        catch (Exception e) { App.Engine.Logging.Warn($"Plugin event failed: {e.GetType().Name}"); }
    }

    private void SetPluginOverlay(PluginInstance plugin, string value)
    {
        if (!plugin.Can(Capability.Osd) || _isClosed || _remoteSessionEnded) return;
        if (string.IsNullOrWhiteSpace(value)) _pluginLabels.Remove(plugin);
        else _pluginLabels[plugin] = value;
        RefreshPluginOverlay();
    }

    private void RefreshPluginOverlay()
    {
        var replacement = _pluginLabels.FirstOrDefault(pair => pair.Key.Manifest.Replaces == Capability.Panel &&
            pair.Key.Can(Capability.Panel) && pair.Key.Can(Capability.Stats) && pair.Key.Can(Capability.Osd));
        bool replaced = replacement.Key != null;
        PluginNetworkPanel.Text = replaced ? replacement.Key!.Identity.Id + " - " + replacement.Value : "";
        PluginNetworkPanel.Visibility = replaced ? Visibility.Visible : Visibility.Collapsed;
        BuiltinNetworkPanel.Visibility = replaced ? Visibility.Collapsed : Visibility.Visible;
        PluginOsdText.Text = string.Join("\n", _pluginLabels.Where(p => p.Key.Manifest.Replaces != Capability.Panel)
            .Take(4).Select(p => p.Key.Identity.Id + " - " + p.Value));
        PluginOsd.Visibility = PluginOsdText.Text.Length == 0 ? Visibility.Collapsed : Visibility.Visible;
    }

    private void PopulateSessionPlugins() => PluginMenus.Populate(SessionPlugins, "session", async (plugin, command) =>
    {
        if (_pluginLifetime == null || _remoteSessionEnded || _isClosed || !SamePluginScope) return;
        var s = _latestStats;
        var result = await plugin.InvokeAsync(new("session")
        {
            Locale = LocalizationService.ActiveLanguage, Command = command.Id, Session = _pluginSession,
            Stats = new(s.RttMs, s.BitrateMbps, s.PacketLossPercent, s.TransportRoute)
        }, _pluginLifetime.Token);
        if (_isClosed || _remoteSessionEnded || !plugin.Active || _pluginLifetime == null || !SamePluginScope) return;
        if (result?.Overlay is { } text) SetPluginOverlay(plugin, text);
        if (result is { Text: null, Overlay: not null, BitrateKbps: null }) return;
        _openFlyoutCount++;
        try
        {
            ReleaseCursorCapture(manualPause: false);
            ReleaseHeldRemoteInput(includeKeys: false);
            SyncKeyboardHookAndCursorCapture();
            if (result?.BitrateKbps is int rate && rate >= 500 && rate <= GetSessionBitrateLimitKbps() &&
                !IsViewOnly && plugin.Can(Capability.Quality))
            {
                if (await PluginUi.Confirm(RootSessionGrid, plugin.Manifest,
                    LocalizationService.Format("Plugin_ConfirmBitrate", (rate / 1000d).ToString("0.###")),
                    LocalizationService.GetString("Gamepad_ApplyBtn")) &&
                    !_isClosed && !_remoteSessionEnded && !IsViewOnly && _clientHandle != IntPtr.Zero &&
                    plugin.Can(Capability.Quality) && rate <= GetSessionBitrateLimitKbps())
                {
                    _preferredBitrateKbps = rate;
                    _autoAdjustBitrate = false;
                    SendUpdatedVideoParams();
                }
            }
            else await PluginMenus.Show(RootSessionGrid, plugin, result?.Text);
        }
        finally
        {
            if (_openFlyoutCount > 0) _openFlyoutCount--;
            if (!_isClosed && !_remoteSessionEnded && _openFlyoutCount == 0)
            {
                VideoInputSurface.Focus(FocusState.Programmatic);
                SyncKeyboardHookAndCursorCapture();
            }
        }
    });
}
