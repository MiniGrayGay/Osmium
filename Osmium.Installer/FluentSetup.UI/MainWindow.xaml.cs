using System.Text;
using Microsoft.UI.Windowing;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Automation;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Microsoft.UI.Composition.SystemBackdrops;
using Osmium.App.Helpers;
using Windows.Graphics;
using Windows.Win32;
using Windows.Win32.Foundation;
using WinRT.Interop;
using static Osmium.App.Services.LocalizationService;

namespace FluentSetupUI;

public sealed partial class MainWindow : Window
{
    private double _scale;
    private bool _options;
    private bool _ready;
    private string _answer = "cancel";
    private string _directory;
    private string _tasks;

    public MainWindow(string version, string tasks, string directory)
    {
        _directory = directory;
        _tasks = tasks;
        InitializeComponent();
        Title = AppTitleBar.Title = GetString("Product");
        AppWindow.SetIcon(Path.Combine(AppContext.BaseDirectory, "Assets", "osmium.ico"));
        ImmersiveWindowHelper.SetCustomTitleBar(this, AppTitleBar);
        if (AppWindow.Presenter is OverlappedPresenter presenter)
        {
            presenter.IsMaximizable = false;
            presenter.IsResizable = false;
        }
        if (MicaController.IsSupported()) SystemBackdrop = new MicaBackdrop();
        else RootGrid.Background = (Brush)Application.Current.Resources["SolidBackgroundFillColorBaseBrush"];
        Question.Text = GetString("InstallTitle");
        PublisherLine.Text = GetString("PublisherLine");
        VersionLine.Text = Format("VersionLine", version);
        LocationLabel.Text = GetString("InstallFolder");
        ChangeLink.Content = GetString("BrowseFolder");
        DesktopCheck.Content = GetString("DesktopShortcut");
        StartMenuCheck.Content = GetString("StartMenuShortcut");
        DriversCheck.Content = GetString("InstallDrivers");
        StartupCheck.Content = GetString("AutoStart");
        LaunchCheck.Content = GetString("LaunchAfter");
        LaunchCheck.IsChecked = true;
        PrimaryButton.Content = GetString("Install");
        ToolTipService.SetToolTip(OptionsButton, GetString("InstallOptions"));
        AutomationProperties.SetName(OptionsButton, GetString("InstallOptions"));
        AppTitleBar.BackRequested += (_, _) => ShowOptions(false);
        RootGrid.ActualThemeChanged += (_, _) => ApplyFrame();
        RootGrid.Loaded += (_, _) =>
        {
            _ready = true;
            RootGrid.XamlRoot.Changed += OnRootChanged;
            ApplyFrame();
            ResizeForDisplay(RootGrid.XamlRoot.RasterizationScale, true);
        };
        Closed += (_, _) =>
        {
            if (_ready) RootGrid.XamlRoot.Changed -= OnRootChanged;
            if (!Console.IsOutputRedirected) return;
            using var output = Console.OpenStandardOutput();
            output.Write(Encoding.ASCII.GetBytes(_answer + "\r\n"));
        };
        ResizeForDisplay(PInvoke.GetDpiForWindow((HWND)WindowNative.GetWindowHandle(this)) / 96d, true);
    }

    private void ApplyFrame() => ImmersiveWindowHelper.ApplyDialogFrame(this, RootGrid.ActualTheme == ElementTheme.Dark);

    private void OnRootChanged(XamlRoot sender, XamlRootChangedEventArgs args)
    {
        if (sender.RasterizationScale != _scale) ResizeForDisplay(sender.RasterizationScale, false);
    }

    private void ResizeForDisplay(double scale, bool center)
    {
        _scale = scale;
        var work = DisplayArea.GetFromWindowId(AppWindow.Id, DisplayAreaFallback.Nearest).WorkArea;
        int width = Math.Min((int)Math.Round(468 * scale), Math.Max(1, work.Width - 20));
        int height = Math.Min((int)Math.Round((_options ? 284 : 258) * scale), Math.Max(1, work.Height - 20));
        var old = AppWindow.Position;
        int y = old.Y + (AppWindow.Size.Height - height) / 2;
        AppWindow.Resize(new SizeInt32(width, height));
        var size = AppWindow.Size;
        int x = center ? work.X + (work.Width - size.Width) / 2 : old.X;
        if (center) y = work.Y + (work.Height - size.Height) / 2;
        AppWindow.Move(new PointInt32(Math.Clamp(x, work.X, work.X + Math.Max(0, work.Width - size.Width)),
            Math.Clamp(y, work.Y, work.Y + Math.Max(0, work.Height - size.Height))));
    }

    private void OnOptionsClick(object sender, RoutedEventArgs args) => ShowOptions(true);

    private void ShowOptions(bool enabled)
    {
        _options = enabled;
        if (enabled)
        {
            LocationLine.Text = _directory;
            DesktopCheck.IsChecked = _tasks[0] == '1';
            StartMenuCheck.IsChecked = _tasks[1] == '1';
            DriversCheck.IsChecked = _tasks[2] == '1';
            StartupCheck.IsChecked = _tasks[3] == '1';
        }
        AppTitleBar.Title = GetString(enabled ? "InstallOptions" : "Product");
        AppTitleBar.IsBackButtonVisible = enabled;
        AppTitleBar.IsBackButtonEnabled = enabled;
        SummaryPage.Visibility = enabled ? Visibility.Collapsed : Visibility.Visible;
        LaunchCheck.Visibility = OptionsButton.Visibility = SummaryPage.Visibility;
        OptionsPage.Visibility = enabled ? Visibility.Visible : Visibility.Collapsed;
        PathMessage.Visibility = Visibility.Collapsed;
        PrimaryButton.Content = GetString(enabled ? "SaveOptions" : "Install");
        ResizeForDisplay(_scale, false);
        PageScroller.ChangeView(null, 0, null, true);
        if (enabled) LocationLine.Focus(FocusState.Programmatic);
        else OptionsButton.Focus(FocusState.Programmatic);
    }

    private async void OnChangeFolder(object sender, RoutedEventArgs args)
    {
        ChangeLink.IsEnabled = false;
        try
        {
            var picker = new Microsoft.Windows.Storage.Pickers.FolderPicker(AppWindow.Id);
            var folder = await picker.PickSingleFolderAsync();
            if (folder is null) return;
            LocationLine.Text = string.Equals(Path.GetFileName(folder.Path), "Osmium", StringComparison.OrdinalIgnoreCase)
                ? folder.Path
                : Path.Combine(folder.Path, "Osmium");
        }
        catch (Exception)
        {
            ShowPathMessage("FolderError");
        }
        finally
        {
            ChangeLink.IsEnabled = true;
        }
    }

    private void OnLocationChanged(object sender, TextChangedEventArgs args)
    {
        if (_ready) PathMessage.Visibility = Visibility.Collapsed;
    }

    private void ShowPathMessage(string key)
    {
        PathMessage.Text = GetString(key);
        PathMessage.Visibility = Visibility.Visible;
        LocationLine.Focus(FocusState.Programmatic);
    }

    private static bool ValidDirectory(string path)
    {
        if (path.Length is < 4 or > 220 || !char.IsAsciiLetter(path[0]) || path[1] != ':' || path[2] != '\\' ||
            path[3..].Split('\\').Any(part => part.Length == 0 || part.EndsWith(' ') || part.EndsWith('.') ||
                part.IndexOfAny(Path.GetInvalidFileNameChars()) >= 0)) return false;
        return !File.Exists(path) && new DriveInfo(path[..3]).DriveType is DriveType.Fixed or DriveType.Removable;
    }

    private static char Flag(CheckBox check) => check.IsChecked == true ? '1' : '0';

    private void OnPrimaryClick(object sender, RoutedEventArgs args)
    {
        if (_options)
        {
            string path = LocationLine.Text.Trim().TrimEnd('\\');
            if (!ValidDirectory(path))
            {
                ShowPathMessage("InvalidPath");
                return;
            }
            _directory = path;
            _tasks = string.Concat(Flag(DesktopCheck), Flag(StartMenuCheck), Flag(DriversCheck), Flag(StartupCheck));
            ShowOptions(false);
            return;
        }
        PrimaryButton.IsEnabled = false;
        _answer = "install:" + _tasks + Flag(LaunchCheck) + ":" + Convert.ToHexString(Encoding.Unicode.GetBytes(_directory));
        Close();
    }
}
