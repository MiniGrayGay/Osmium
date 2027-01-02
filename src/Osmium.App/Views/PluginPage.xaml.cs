using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Microsoft.UI.Xaml.Navigation;
using Osmium.App.Services;
using Osmium.Plugins;
using Osmium.PluginSdk;
using Windows.ApplicationModel.DataTransfer;

namespace Osmium.App.Views;

public sealed partial class PluginPage : Page
{
    private string _id = "";

    public PluginPage()
    {
        InitializeComponent();
        Loaded += (_, _) =>
        {
            if (App.MainWindowInstance is { } window) window.PluginsChanged += Render;
            Render();
        };
        Unloaded += (_, _) =>
        {
            if (App.MainWindowInstance is { } window) window.PluginsChanged -= Render;
        };
    }

    protected override void OnNavigatedTo(NavigationEventArgs e)
    {
        base.OnNavigatedTo(e);
        _id = e.Parameter as string ?? "";
    }

    private void Render()
    {
        Body.Children.Clear();
        var plugin = App.MainWindowInstance?.Plugins?.Installed.FirstOrDefault(p => p.Identity.Id == _id && p.Active);
        if (plugin == null) return;
        var manifest = plugin.Manifest;
        string Label(string text) => manifest.Label(LocalizationService.ActiveLanguage, text);
        Body.Children.Add(PluginUi.Text(PluginUi.L("Title") + " - " + Label(manifest.Name), 24));
        Body.Children.Add(PluginUi.Text(manifest.Id + " / " + manifest.Version));
        if (manifest.Description.Length > 0) Body.Children.Add(PluginUi.Text(Label(manifest.Description)));
        var options = new StackPanel { Spacing = 12 };
        PluginUi.AddSettings(options, plugin);
        if (options.Children.Count > 0) Body.Children.Add(PluginUi.Card(options));
        var result = PluginUi.Text("");
        result.IsTextSelectionEnabled = true;
        var actions = new StackPanel { Spacing = 8 };
        foreach (var command in manifest.Commands.Where(c => c.Surface == "page"))
        {
            var button = PluginUi.Button(Label(command.Label));
            button.Click += async (_, _) =>
            {
                if (!plugin.Active || !IsLoaded) return;
                button.IsEnabled = false;
                try
                {
                    string? selected = null;
                    if (plugin.Can(Capability.Paste))
                    {
                        string prompt = PluginUi.L("ReadNow");
                        if (plugin.Can(Capability.Export)) prompt += "\n\n" + PluginUi.L("Share");
                        if (!await PluginUi.Confirm(this, plugin, prompt) || !plugin.Can(Capability.Paste) || !IsLoaded) return;
                        var clip = Clipboard.GetContent();
                        if (clip.Contains(StandardDataFormats.Text))
                        {
                            var value = await clip.GetTextAsync();
                            if (value.Length <= 4096) selected = value;
                        }
                    }
                    if (!IsLoaded) return;
                    var reply = await plugin.InvokeAsync(new("page")
                    {
                        Command = command.Id, Locale = LocalizationService.ActiveLanguage, Clipboard = selected
                    });
                    if (!IsLoaded || !plugin.Active) return;
                    result.Text = reply == null ? PluginUi.L("Failed") : reply.Text ?? PluginUi.L("Done");
                    if (reply?.Clipboard is { } content && plugin.Can(Capability.Copy) &&
                        await PluginUi.Confirm(this, plugin, PluginUi.L("Copy") + "\n\n" + content) &&
                        IsLoaded && plugin.Can(Capability.Copy))
                    {
                        var data = new DataPackage();
                        data.SetText(content);
                        Clipboard.SetContent(data);
                    }
                }
                catch (Exception) { result.Text = PluginUi.L("Failed"); }
                finally { button.IsEnabled = true; }
            };
            actions.Children.Add(button);
        }
        actions.Children.Add(result);
        Body.Children.Add(PluginUi.Card(actions));
    }
}

internal static class PluginUi
{
    public static string L(string key) => LocalizationService.GetString("Plugin_" + key);
    private static FontFamily Font => (FontFamily)Application.Current.Resources["AppGlobalFont"];
    public static Button Button(string text) => new()
    {
        FontFamily = Font, Content = Text(text), CornerRadius = new CornerRadius(7), Padding = new Thickness(14, 7, 14, 7)
    };

    public static TextBlock Text(string text, double size = 14) => new()
    {
        FontFamily = Font, FontSize = size, Text = text, TextWrapping = TextWrapping.Wrap,
        FontWeight = size > 14 ? Microsoft.UI.Text.FontWeights.SemiBold : Microsoft.UI.Text.FontWeights.Normal
    };

    public static Border Card(UIElement content) => new()
    {
        Style = (Style)Application.Current.Resources["OsmiumCardContainerStyle"],
        Padding = new Thickness(18), Child = content
    };

    public static Task<bool> Confirm(FrameworkElement host, PluginInstance plugin, string body) =>
        Confirm(host, plugin.Manifest, body, LocalizationService.GetString("Dialog_Ok"));

    public static async Task<bool> Confirm(FrameworkElement host, PluginManifest m, string body, string accept)
    {
        if (host.XamlRoot == null || MainWindow.PluginsLocked) return false;
        var dialog = new ContentDialog
        {
            XamlRoot = host.XamlRoot, RequestedTheme = host.ActualTheme,
            Title = Text(L("Title") + " - " + m.Id, 18),
            Content = new ScrollViewer { MaxHeight = 320, Content = Text(body) },
            PrimaryButtonText = accept, CloseButtonText = LocalizationService.GetString("Dialog_Cancel"),
            DefaultButton = ContentDialogButton.Close
        };
        return await dialog.ShowAsync() == ContentDialogResult.Primary && host.IsLoaded && !MainWindow.PluginsLocked;
    }

    public static void AddSettings(StackPanel panel, PluginInstance plugin)
    {
        var manifest = plugin.Manifest;
        if (manifest.Settings.Length == 0) return;
        string Label(string value) => manifest.Label(LocalizationService.ActiveLanguage, value);
        var read = new Dictionary<string, Func<string>>();
        foreach (var field in manifest.Settings)
        {
            string initial = plugin.Settings[field.Id];
            string title = Label(field.Label);
            switch (field.Type)
            {
                case "toggle":
                    var toggle = new CheckBox { Content = Text(title), IsChecked = initial == "true" };
                    panel.Children.Add(toggle);
                    read[field.Id] = () => toggle.IsChecked == true ? "true" : "false";
                    break;
                case "choice":
                    var choices = field.Choices!;
                    var select = new ComboBox { Header = Text(title), FontFamily = Font, HorizontalAlignment = HorizontalAlignment.Stretch };
                    foreach (var choice in choices) select.Items.Add(Label(choice));
                    select.SelectedIndex = Array.IndexOf(choices, initial);
                    panel.Children.Add(select);
                    read[field.Id] = () => choices[select.SelectedIndex];
                    break;
                case "slider":
                    var slider = new Slider { Header = Text(title), Minimum = 0, Maximum = 100, StepFrequency = 1,
                        Value = int.Parse(initial, System.Globalization.CultureInfo.InvariantCulture) };
                    panel.Children.Add(slider);
                    read[field.Id] = () => ((int)slider.Value).ToString(System.Globalization.CultureInfo.InvariantCulture);
                    break;
                default:
                    var box = new TextBox { Header = Text(title), Text = initial, FontFamily = Font, MaxLength = 160 };
                    panel.Children.Add(box);
                    read[field.Id] = () => box.Text;
                    break;
            }
        }
        var save = Button(LocalizationService.GetString("Acc_SaveBtn"));
        var status = Text("");
        save.Click += (_, _) =>
        {
            try
            {
                if (plugin.Active && App.MainWindowInstance?.Plugins is { } manager)
                    manager.Configure(plugin, read.ToDictionary(p => p.Key, p => p.Value()));
            }
            catch (Exception) { status.Text = L("Failed"); }
        };
        panel.Children.Add(save);
        panel.Children.Add(status);
    }
}
