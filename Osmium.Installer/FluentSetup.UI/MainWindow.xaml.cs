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
    private string _directory;
    private string _tasks;

    public MainWindow(string version, string tasks, string directory, bool removing, string pipeName, uint parentPid)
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
        _removing = removing;
        Question.Text = GetString(removing ? "RemoveTitle" : "InstallTitle");
        PublisherLine.Text = GetString(removing ? "RemoveNotice" : "PublisherLine");
        VersionLine.Text = Format("VersionLine", version);
        LocationLabel.Text = GetString("InstallFolder");
        ChangeLink.Content = GetString("BrowseFolder");
        DesktopCheck.Content = GetString("DesktopShortcut");
        StartMenuCheck.Content = GetString("StartMenuShortcut");
        DriversCheck.Content = GetString("InstallDrivers");
        StartupCheck.Content = GetString("AutoStart");
        LaunchCheck.Content = GetString("LaunchAfter");
        LaunchCheck.IsChecked = true;
        PrimaryButton.Content = GetString(removing ? "Remove" : "Install");
        PrimaryButton.IsEnabled = false;
        if (removing)
        {
            LaunchCheck.Visibility = OptionsButton.Visibility = Visibility.Collapsed;
            CancelButton.Visibility = Visibility.Visible;
            CancelButton.Content = GetString("Cancel");
        }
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
        AppWindow.Closing += (_, args) => args.Cancel = _running;
        Closed += (_, _) =>
        {
            if (_ready) RootGrid.XamlRoot.Changed -= OnRootChanged;
            EndFileProgress();
            _closed = true;
            if (!_finished) SendSelection("cancel");
            _pipe.Dispose();
        };
        _ = ConnectAsync(pipeName, parentPid);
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
        if (!_options) ShowOptions(true);
        PathMessage.Text = GetString(key);
        PathMessage.Visibility = Visibility.Visible;
        LocationLine.Focus(FocusState.Programmatic);
    }

    private static bool ValidDirectory(string path)
    {
        if (path.Length is < 4 or > 220 || !char.IsAsciiLetter(path[0]) || path[1] != ':' || path[2] != '\\' ||
            path[3..].Split('\\').Any(part => part.Length == 0 || part.EndsWith(' ') || part.EndsWith('.') ||
                part.IndexOfAny(Path.GetInvalidFileNameChars()) >= 0)) return false;
        if (new DriveInfo(path[..3]).DriveType is not (DriveType.Fixed or DriveType.Removable)) return false;
        for (var current = new DirectoryInfo(path); current is not null; current = current.Parent)
        {
            if (File.Exists(current.FullName) || current.LinkTarget is not null) return false;
        }
        return true;
    }

    private static bool IsWebViewCache(FileSystemInfo entry)
    {
        return entry is DirectoryInfo && entry.Name.Equals("Osmium.exe.WebView2", StringComparison.OrdinalIgnoreCase) &&
               !entry.Attributes.HasFlag(FileAttributes.ReparsePoint);
    }

    private bool AcceptDirectory(string path)
    {
        try
        {
            if (!ValidDirectory(path))
            {
                ShowPathMessage("InvalidPath");
                return false;
            }
            var directory = new DirectoryInfo(path);
            if (!directory.Exists) return true;
            var app = new FileInfo(Path.Combine(path, "Osmium.exe"));
            if (app.Exists)
            {
                if (!app.Attributes.HasFlag(FileAttributes.ReparsePoint)) return true;
                var host = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles),
                    "Osmium.System", "Osmium.exe");
                if (string.Equals(app.ResolveLinkTarget(true)?.FullName, host, StringComparison.OrdinalIgnoreCase)) return true;
            }
            if (directory.EnumerateFileSystemInfos().All(IsWebViewCache)) return true;
            ShowPathMessage("NotEmpty");
        }
        catch (Exception error) when (error is IOException or UnauthorizedAccessException or ArgumentException)
        {
            ShowPathMessage("FolderUnavailable");
        }
        return false;
    }

    private static char Flag(CheckBox check) => check.IsChecked == true ? '1' : '0';

    private void OnPrimaryClick(object sender, RoutedEventArgs args)
    {
        if (_options)
        {
            string path = LocationLine.Text.Trim().TrimEnd('\\');
            if (!AcceptDirectory(path)) return;
            _directory = path;
            _tasks = string.Concat(Flag(DesktopCheck), Flag(StartMenuCheck), Flag(DriversCheck), Flag(StartupCheck));
            ShowOptions(false);
            return;
        }
        if (_finished)
        {
            Close();
            return;
        }
        if (_running) return;
        if (!_removing && !AcceptDirectory(_directory)) return;
        _running = true;
        Question.Text = GetString(_removing ? "Removing" : "Installing");
        PublisherLine.Text = VersionLine.Text;
        VersionLine.Visibility = Visibility.Collapsed;
        PrimaryButton.Visibility = OptionsButton.Visibility = LaunchCheck.Visibility = CancelButton.Visibility = Visibility.Collapsed;
        ProgressPanel.Visibility = Visibility.Visible;
        Progress.IsIndeterminate = true;
        StatusText.Text = GetString(_removing ? "RemovingFiles" : "Preparing");
        SendSelection(_removing ? "remove" :
            "install:" + _tasks + Flag(LaunchCheck) + ":" + Convert.ToHexString(Encoding.Unicode.GetBytes(_directory)));
    }
}
