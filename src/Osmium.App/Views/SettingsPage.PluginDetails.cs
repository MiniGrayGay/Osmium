using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Microsoft.UI.Xaml.Media.Imaging;
using Osmium.App.Services;
using Osmium.Core.Services;
using Osmium.Plugins;

namespace Osmium.App.Views;

public sealed partial class SettingsPage
{
    private string? _selectedPlugin;
    private PluginManager? _detailScope;

    private async Task OpenPluginStore(Button button)
    {
        button.IsEnabled = false;
        try
        {
            var account = App.Engine.AccountService;
            var generation = account.LoginGeneration;
            if (!account.CanUseFeedbackAccount)
            {
                PluginNotice("SignIn", InfoBarSeverity.Informational);
                return;
            }
            var ticket = await account.CreateFeedbackUploadAsync(FeedbackTarget.Plugins, [], generation);
            if (!IsLoaded || _currentTabIndex != PluginTabIndex || MainWindow.PluginsLocked) return;
            if (ticket?.Ticket == null || !account.CanUseFeedbackAccount) PluginNotice("Failed");
            else FeedbackPortalWindow.Show(account, generation, ticket);
        }
        catch (Exception) { PluginNotice("Failed"); }
        finally { button.IsEnabled = true; }
    }

    private void SelectPlugin(string? id)
    {
        _selectedPlugin = id;
        _pluginNotice.IsOpen = false;
        RenderPluginCards();
        SettingsScrollViewer.ChangeView(null, 0, null, true);
    }

    private static StackPanel Row() => new() { Orientation = Orientation.Horizontal, Spacing = 10 };

    private static Border Artwork(PluginInstance plugin, bool banner, int size)
    {
        var holder = new Border
        {
            CornerRadius = new CornerRadius(banner ? 14 : 12),
            Height = size, Width = banner ? double.NaN : size,
            Child = new FontIcon { Glyph = "\uE74C", FontSize = size * .45 }
        };
        async void Load(object sender, RoutedEventArgs e)
        {
            holder.Loaded -= Load;
            try
            {
                var bytes = await Task.Run(() => plugin.Artwork(banner));
                if (!holder.IsLoaded || bytes == null) return;
                using var stream = new MemoryStream(bytes, false);
                using var source = stream.AsRandomAccessStream();
                var image = new BitmapImage { DecodePixelWidth = banner ? 1520 : 160 };
                await image.SetSourceAsync(source);
                holder.Child = null;
                holder.Background = new ImageBrush { ImageSource = image, Stretch = Stretch.UniformToFill };
            }
            catch (Exception error) { App.Engine.Logging.Warn($"Plugin image: {error.GetType().Name}"); }
        }
        holder.Loaded += Load;
        return holder;
    }

    private static string SizeLabel(int bytes) =>
        bytes >= 1048576 ? $"{bytes / 1048576d:0.##} MiB" : $"{bytes / 1024d:0.#} KiB";

    private static string PluginState(PluginInstance plugin) =>
        PluginUi.L(plugin.Failures >= 3 ? "Stopped" : plugin.Active ? "On" : "Off");

    private static Grid PluginHeader(PluginInstance plugin, bool detail)
    {
        var m = plugin.Manifest;
        var grid = new Grid { ColumnSpacing = 14 };
        grid.ColumnDefinitions.Add(new() { Width = GridLength.Auto });
        grid.ColumnDefinitions.Add(new() { Width = new(1, GridUnitType.Star) });
        grid.ColumnDefinitions.Add(new() { Width = GridLength.Auto });
        grid.Children.Add(Artwork(plugin, false, detail ? 68 : 48));
        var title = new StackPanel { Spacing = 3, VerticalAlignment = VerticalAlignment.Center };
        title.Children.Add(PluginUi.Text(m.Label(LocalizationService.ActiveLanguage, m.Name), detail ? 22 : 16));
        string version = PluginUi.L("Version") + " " + m.Version;
        string author = string.IsNullOrWhiteSpace(m.Author) ? "" : m.Author + "   -   ";
        title.Children.Add(PluginUi.Text(author + version + "   -   " + SizeLabel(plugin.Size), 13));
        if (detail) title.Children.Add(PluginUi.Text(m.Id, 12));
        Grid.SetColumn(title, 1);
        grid.Children.Add(title);
        var end = Row();
        end.VerticalAlignment = VerticalAlignment.Center;
        end.Children.Add(PluginUi.Text(PluginState(plugin), 13));
        if (!detail) end.Children.Add(new FontIcon { Glyph = "\uE76C", FontSize = 12 });
        Grid.SetColumn(end, 2);
        grid.Children.Add(end);
        return grid;
    }

    private Button PluginRow(PluginInstance plugin)
    {
        var button = new Button
        {
            Content = PluginHeader(plugin, false), HorizontalAlignment = HorizontalAlignment.Stretch,
            HorizontalContentAlignment = HorizontalAlignment.Stretch, CornerRadius = new CornerRadius(12),
            Padding = new Thickness(16, 14, 16, 14)
        };
        button.Click += (_, _) => SelectPlugin(plugin.Identity.Id);
        return button;
    }

    private void RenderDetails(PluginManager manager, PluginInstance plugin)
    {
        var m = plugin.Manifest;
        var back = PluginUi.Button(PluginUi.L("Back"));
        back.Click += (_, _) => SelectPlugin(null);
        var top = Row();
        top.Children.Add(back);
        var update = PluginUi.Button(PluginUi.L("CheckUpdate"));
        update.IsEnabled = !manager.SafeMode;
        update.Click += async (_, _) =>
        {
            update.IsEnabled = false;
            try
            {
                bool Current() => IsLoaded && _currentTabIndex == PluginTabIndex && _selectedPlugin == m.Id &&
                    manager.Installed.Contains(plugin);
                var result = await PluginInstallation.Request(this, manager, m.Id, null, Current);
                if (!IsLoaded || _selectedPlugin != m.Id || App.MainWindowInstance?.Plugins != manager) return;
                PluginNotice(result, result == "Installed" ? InfoBarSeverity.Success :
                    result == "Failed" ? InfoBarSeverity.Error : InfoBarSeverity.Informational);
            }
            finally { update.IsEnabled = true; }
        };
        top.Children.Add(update);
        PluginCards.Children.Add(top);
        PluginCards.Children.Add(_pluginNotice);
        if (plugin.HasBanner) PluginCards.Children.Add(Artwork(plugin, true, 214));
        var details = new StackPanel { Spacing = 12 };
        details.Children.Add(PluginHeader(plugin, true));
        if (m.Description.Length > 0) details.Children.Add(PluginUi.Text(m.Label(LocalizationService.ActiveLanguage, m.Description)));
        var links = Row();
        if (m.Github is { } github)
        {
            var source = PluginUi.Button("GitHub");
            source.Click += async (_, _) => await FeedbackPortalWindow.OpenStoreLink(github);
            links.Children.Add(source);
        }
        if (m.Sponsor is { } url)
        {
            var donate = PluginUi.Button(PluginUi.L("Sponsor"));
            donate.Click += async (_, _) => await FeedbackPortalWindow.OpenStoreLink(url);
            links.Children.Add(donate);
        }
        if (links.Children.Count > 0) details.Children.Add(links);
        string format = m.Entry switch { "none" => "JSON", "plugin.wasm" => "WebAssembly", _ => ".NET DLL" };
        var hash = PluginUi.Text(format + "   -   SHA-256   " + plugin.Identity.Sha256, 12);
        hash.IsTextSelectionEnabled = true;
        details.Children.Add(hash);
        PluginCards.Children.Add(PluginUi.Card(details));
        PluginCards.Children.Add(PluginPermissions(manager, plugin));
    }
}
