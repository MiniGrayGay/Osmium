using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Osmium.App.Services;
using Osmium.App.Views;
using Osmium.Plugins;

namespace Osmium.App;

public sealed partial class MainWindow
{
    private readonly Dictionary<string, NavigationViewItem> _extensionLinks = new();
    private (string Account, string Server, long Generation) _pluginScope;
    private int _pluginRevision;
    private volatile bool _pluginsClosed;
    private bool _wasControlled;
    internal PluginManager? Plugins { get; private set; }
    internal event Action? PluginsChanged;

    private void InitializePlugins()
    {
        App.Engine.AccountService.SessionChanged += PluginScopeChanged;
        App.Engine.Coordinator.HostSettingsLockChanged += PluginControlChanged;
        App.Engine.Coordinator.RemoteSessionStateChanged += PluginScopeChanged;
        LocalizationService.LanguageChanged += PluginUiChanged;
        Closed += (_, _) =>
        {
            _pluginsClosed = true;
            ++_pluginRevision;
            App.Engine.AccountService.SessionChanged -= PluginScopeChanged;
            App.Engine.Coordinator.HostSettingsLockChanged -= PluginControlChanged;
            App.Engine.Coordinator.RemoteSessionStateChanged -= PluginScopeChanged;
            LocalizationService.LanguageChanged -= PluginUiChanged;
            Plugins?.Dispose();
            Plugins = null;
        };
        PluginScopeChanged();
    }

    private void PluginScopeChanged() => DispatcherQueue.TryEnqueue(() => LoadPlugins(false));
    private void PluginControlChanged() => DispatcherQueue.TryEnqueue(() => LoadPlugins(true));
    private void PluginUiChanged() => DispatcherQueue.TryEnqueue(RefreshPluginUi);

    internal static (string Account, string Server, long Generation) ActivePluginScope()
    {
        var engine = App.Engine;
        var account = engine.AccountService;
        return (account.IsLoggedIn ? account.CurrentUserId : "", engine.SettingsService.Settings.SignalingServerUrl,
            account.LoginGeneration);
    }

    [System.Runtime.InteropServices.DllImport("user32.dll", EntryPoint = "GetSystemMetrics")]
    private static extern int PluginSystemMetrics(int index);
    private static bool IsRemoteDesktop() => PluginSystemMetrics(0x1000) != 0;

    internal static bool PluginsLocked => App.Engine.Coordinator.IsHostSettingsLocked ||
        App.Engine.AccountService.IsLocked || IsRemoteDesktop();

    private async void LoadPlugins(bool invalidate)
    {
        if (_pluginsClosed) return;
        var scope = ActivePluginScope();
        bool locked = PluginsLocked;
        if (scope == _pluginScope && Plugins != null)
        {
            if (_wasControlled != locked || invalidate)
            {
                _wasControlled = locked;
                Plugins.Refresh();
            }
            return;
        }
        _wasControlled = locked;
        _pluginScope = scope;
        var revision = ++_pluginRevision;
        Plugins?.Dispose();
        Plugins = null;
        RefreshPluginUi();
        try
        {
            var root = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Osmium", "Plugins");
            var runtime = Path.Combine(AppContext.BaseDirectory, "PluginHost");
            bool safe = Environment.GetCommandLineArgs().Contains("--no-plugins", StringComparer.OrdinalIgnoreCase);
            var manager = await Task.Run(() => new PluginManager(root, runtime, scope.Account, scope.Server,
                () => !_pluginsClosed && ActivePluginScope() == scope && !PluginsLocked, safe));
            if (_pluginsClosed || revision != _pluginRevision || scope != ActivePluginScope())
            {
                manager.Dispose();
                return;
            }
            Plugins = manager;
            manager.Changed += PluginUiChanged;
            RefreshPluginUi();
        }
        catch (Exception e)
        {
            App.Engine.Logging.Warn($"Plugin initialization failed: {e.GetType().Name}");
        }
    }

    private void RefreshPluginUi()
    {
        if (_pluginsClosed) return;
        var pages = Plugins?.Installed.Where(p => p.Active && p.Manifest.Commands.Any(c => c.Surface == "page")).ToArray() ?? [];
        foreach (var (id, link) in _extensionLinks.ToArray())
        {
            if (pages.Any(p => p.Identity.Id == id)) continue;
            if (ReferenceEquals(NavView.SelectedItem, link)) NavigateToSettings("Plugins");
            NavView.MenuItems.Remove(link);
            _extensionLinks.Remove(id);
        }
        foreach (var plugin in pages)
        {
            if (!_extensionLinks.TryGetValue(plugin.Identity.Id, out var link))
            {
                link = new NavigationViewItem { Tag = "Plugin:" + plugin.Identity.Id, Icon = new FontIcon { Glyph = "\uE74C" } };
                _extensionLinks.Add(plugin.Identity.Id, link);
                int index = NavView.MenuItems.IndexOf(NavHeaderLan);
                if (index < 0) NavView.MenuItems.Add(link);
                else NavView.MenuItems.Insert(index, link);
            }
            var m = plugin.Manifest;
            link.Content = new TextBlock { Text = LocalizationService.GetString("Plugin_Title") + " - " +
                m.Label(LocalizationService.ActiveLanguage, m.Name), TextTrimming = Microsoft.UI.Xaml.TextTrimming.CharacterEllipsis,
                FontFamily = (FontFamily)Microsoft.UI.Xaml.Application.Current.Resources["AppGlobalFont"] };
            ToolTipService.SetToolTip(link, LocalizationService.GetString("Plugin_Title") + " - " + m.Id);
        }
        PluginsChanged?.Invoke();
    }
}
