using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Osmium.App.Services;
using Osmium.Plugins;
using Osmium.PluginSdk;

namespace Osmium.App.Views;

public sealed partial class SettingsPage
{
    private readonly InfoBar _pluginNotice = new() { IsClosable = true };
    private readonly HashSet<string> _expandedPlugins = [];

    private void SubscribePlugins()
    {
        if (App.MainWindowInstance is not { } window) return;
        window.PluginsChanged -= RenderPluginCards;
        window.PluginsChanged += RenderPluginCards;
        if (_currentTabIndex == PluginTabIndex) RenderPluginCards();
    }

    private void UnsubscribePlugins()
    {
        if (App.MainWindowInstance is { } window) window.PluginsChanged -= RenderPluginCards;
    }

    private void PluginNotice(string key, InfoBarSeverity severity = InfoBarSeverity.Error)
    {
        _pluginNotice.Message = PluginUi.L(key);
        _pluginNotice.Severity = severity;
        _pluginNotice.IsOpen = true;
    }

    private void RenderPluginCards()
    {
        if (_currentTabIndex != PluginTabIndex) return;
        PluginCards.Children.Clear();
        if (App.MainWindowInstance?.Plugins is not { } manager)
        {
            PluginCards.Children.Add(new ProgressRing { IsActive = true });
            return;
        }
        bool blocked = MainWindow.PluginsLocked;
        var bar = new Grid { ColumnSpacing = 10 };
        bar.ColumnDefinitions.Add(new() { Width = new(1, GridUnitType.Star) });
        bar.ColumnDefinitions.Add(new() { Width = GridLength.Auto });
        var install = PluginUi.Button(PluginUi.L("Install"));
        install.Style = (Style)Application.Current.Resources["AccentButtonStyle"];
        install.IsEnabled = !blocked && !manager.SafeMode;
        install.Click += async (_, _) => await InstallPlugin(manager, install);
        var network = new ToggleSwitch { Header = PluginUi.Text(PluginUi.L("Online")), IsOn = manager.Online,
            IsEnabled = !blocked && !manager.SafeMode };
        network.Toggled += (_, _) =>
        {
            try { manager.SetOnline(network.IsOn); }
            catch (Exception) { PluginNotice("Failed"); RenderPluginCards(); }
        };
        Grid.SetColumn(install, 1);
        bar.Children.Add(network);
        bar.Children.Add(install);
        PluginCards.Children.Add(PluginUi.Card(bar));
        PluginCards.Children.Add(_pluginNotice);
        if (blocked || manager.SafeMode)
            PluginCards.Children.Add(PluginUi.Text(PluginUi.L(blocked ? "Locked" : "Safe")));
        if (blocked) return;
        var installed = manager.Installed;
        if (installed.Length == 0) PluginCards.Children.Add(PluginUi.Text(PluginUi.L("Empty")));
        foreach (var plugin in installed)
            PluginCards.Children.Add(PluginCard(manager, plugin));
    }

    private async Task InstallPlugin(PluginManager manager, Button button)
    {
        button.IsEnabled = false;
        try
        {
            if (App.MainWindowInstance is not { } window || MainWindow.PluginsLocked) return;
            var picker = new Microsoft.Windows.Storage.Pickers.FileOpenPicker(window.AppWindow.Id);
            picker.FileTypeFilter.Add(".osplugin");
            var file = await picker.PickSingleFileAsync();
            if (file == null) return;
            var package = await Task.Run(() => Package.Open(file.Path));
            var manifest = package.Manifest;
            var old = manager.Installed.FirstOrDefault(p => p.Identity.Id == manifest.Id);
            string text = PluginUi.L("Unsigned") + (old != null ? "\n\n" + PluginUi.L("Replace") : "") +
                $"\n\n{manifest.Name}   {manifest.Version}\n{manifest.Author}\nSHA-256   {package.Digest}";
            if (manifest.Permissions.Length > 0)
                text += "\n\n" + PluginUi.L("Access") + "\n" +
                    string.Join("\n", manifest.Permissions.Select(key => PluginUi.L(key.Replace('.', '_'))));
            foreach (var endpoint in manifest.Endpoints) text += $"\n{endpoint.Method}   {endpoint.Url}";
            if (!IsLoaded || _currentTabIndex != PluginTabIndex || window.Plugins != manager ||
                !await PluginUi.Confirm(this, manifest, text, LocalizationService.GetString("Dialog_DriverActionInstall"))) return;
            if (window.Plugins != manager || _currentTabIndex != PluginTabIndex || MainWindow.PluginsLocked) return;
            _expandedPlugins.Add(manifest.Id);
            await Task.Run(() => manager.Install(package));
            PluginNotice("Installed", InfoBarSeverity.Success);
        }
        catch (Exception e)
        {
            App.Engine.Logging.Warn($"Plugin installation failed: {e.GetType().Name}");
            PluginNotice("Invalid");
        }
        finally { button.IsEnabled = !MainWindow.PluginsLocked; }
    }

    private Expander PluginCard(PluginManager manager, PluginInstance plugin)
    {
        var m = plugin.Manifest;
        string Local(string value) => m.Label(LocalizationService.ActiveLanguage, value);
        var header = new StackPanel { Spacing = 3 };
        header.Children.Add(PluginUi.Text(Local(m.Name) + "   " + m.Version, 16));
        string state = plugin.Failures >= 3 ? "Stopped" : plugin.Active ? "On" : "Off";
        header.Children.Add(PluginUi.Text(m.Id + " - " + PluginUi.L(state), 12));
        var card = new Expander
        {
            Header = header, HorizontalAlignment = HorizontalAlignment.Stretch,
            HorizontalContentAlignment = HorizontalAlignment.Stretch, IsExpanded = _expandedPlugins.Contains(m.Id)
        };
        card.Expanding += (_, _) => _expandedPlugins.Add(m.Id);
        card.Collapsed += (_, _) => _expandedPlugins.Remove(m.Id);
        var panel = new StackPanel { Spacing = 10 };
        card.Content = panel;
        if (m.Description.Length != 0) panel.Children.Add(PluginUi.Text(Local(m.Description)));
        panel.Children.Add(PluginUi.Text(m.Author + "   " + (m.Entry switch { "none" => "JSON", "plugin.wasm" => "WebAssembly", _ => ".NET DLL" }) + "\nSHA-256   " + plugin.Identity.Sha256, 12));
        var grants = new Dictionary<string, CheckBox>();
        void Grant(string id, string label)
        {
            var box = new CheckBox { Content = PluginUi.Text(label), IsChecked = plugin.Granted(id), IsEnabled = !manager.SafeMode };
            grants.Add(id, box);
            panel.Children.Add(box);
        }
        if (m.Permissions.Length > 0) panel.Children.Add(PluginUi.Text(PluginUi.L("Access"), 16));
        foreach (var key in m.Permissions) Grant(key, PluginUi.L(key.Replace('.', '_')));
        if (m.Endpoints.Length > 0)
        {
            foreach (var target in m.Endpoints)
                Grant("endpoint:" + target.Id, target.Method + "   " + target.Url);
            panel.Children.Add(PluginUi.Text(PluginUi.L("Share"), 13));
        }
        if (m.Replaces != null) panel.Children.Add(PluginUi.Text(PluginUi.L("Exclusive")));
        var remember = new CheckBox { Content = PluginUi.Text(PluginUi.L("Remember")), IsChecked = plugin.Persistent,
            IsEnabled = !manager.SafeMode };
        panel.Children.Add(remember);
        var actions = new StackPanel { Orientation = Orientation.Horizontal, Spacing = 8 };
        var apply = PluginUi.Button(plugin.Enabled ? LocalizationService.GetString("Acc_SaveBtn") : PluginUi.L("Enable"));
        apply.IsEnabled = !manager.SafeMode;
        apply.Click += async (_, _) =>
        {
            try
            {
                var selected = grants.Where(x => x.Value.IsChecked == true).Select(x => x.Key).ToArray();
                string body = PluginUi.L("Unsigned") + "\n\n" +
                    string.Join("\n", selected.Select(key => ((TextBlock)grants[key].Content).Text));
                if (selected.Contains(Capability.Export)) body += "\n\n" + PluginUi.L("Share");
                if (m.Replaces != null && selected.Contains(m.Replaces)) body += "\n\n" + PluginUi.L("Exclusive");
                if (!await PluginUi.Confirm(this, m, body, plugin.Enabled ? LocalizationService.GetString("Acc_SaveBtn") : PluginUi.L("Enable"))) return;
                manager.Apply(plugin, true, selected, plugin.Settings, remember.IsChecked == true);
                PluginNotice("Done", InfoBarSeverity.Success);
            }
            catch (Exception) { PluginNotice("Failed"); }
        };
        actions.Children.Add(apply);
        if (plugin.Enabled)
        {
            var stop = PluginUi.Button(PluginUi.L("Disable"));
            stop.Click += (_, _) =>
            {
                try { manager.Apply(plugin, false, [], plugin.Settings); }
                catch (Exception) { PluginNotice("Failed"); }
            };
            actions.Children.Add(stop);
        }
        var remove = PluginUi.Button(LocalizationService.GetString("Acc_RemoveBtn"));
        remove.Click += async (_, _) =>
        {
            try
            {
                if (await PluginUi.Confirm(this, plugin, PluginUi.L("Remove")))
                {
                    manager.Remove(plugin);
                    _expandedPlugins.Remove(m.Id);
                }
            }
            catch (Exception) { PluginNotice("Failed"); }
        };
        actions.Children.Add(remove);
        panel.Children.Add(actions);
        if (plugin.Active && !m.Commands.Any(c => c.Surface == "page")) PluginUi.AddSettings(panel, plugin);
        if (m.Endpoints.Length > 0)
        {
            var history = new StackPanel { Spacing = 4 };
            var refresh = PluginUi.Button(PluginUi.L("Activity"));
            refresh.Click += (_, _) =>
            {
                history.Children.Clear();
                var entries = plugin.Transfers;
                foreach (var item in entries)
                    history.Children.Add(PluginUi.Text($"{item.At:T}   {item.Destination}   {item.Status}    ↑ {item.Sent:N0} B   ↓ {item.Received:N0} B", 12));
                if (entries.Length == 0) history.Children.Add(PluginUi.Text("—"));
            };
            panel.Children.Add(refresh);
            panel.Children.Add(history);
        }
        return card;
    }
}
