using System.Diagnostics;
using Microsoft.UI;
using Microsoft.UI.Windowing;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Media;
using Microsoft.Web.WebView2.Core;
using Osmium.App.Helpers;
using Osmium.App.Services;
using Osmium.Core.Models;
using Osmium.Core.Network;
using Osmium.Core.Services;
using Windows.Graphics;
using Windows.UI;

namespace Osmium.App.Views;

public sealed partial class CloudCaptchaWindow : Window
{
    private const string ResultPath = "/api/auth/result";
    private static readonly TimeSpan PollInterval = TimeSpan.FromSeconds(5);
    private static readonly TimeSpan LongPollThreshold = TimeSpan.FromSeconds(11);

    private readonly Uri _captchaUri;
    private readonly SemaphoreSlim _pollWake = new(0, 1);
    private readonly CancellationTokenSource _cts = new();
    private readonly Func<CancellationToken, Task<TimeSpan?>> _pollAsync;
    private bool _finished;
    private bool _resultNotificationReceived;

    private CloudCaptchaWindow(Uri captchaUri, Func<CancellationToken, Task<TimeSpan?>> pollAsync)
    {
        var query = System.Web.HttpUtility.ParseQueryString(captchaUri.Query);
        query["locale"] = LocalizationService.ActiveLanguage;
        _captchaUri = new UriBuilder(captchaUri) { Query = query.ToString() }.Uri;
        _pollAsync = pollAsync;

        CrashReports.TrackView(typeof(CloudCaptchaWindow), CrashUiAction.Creating);
        InitializeComponent();
        ImmersiveWindowHelper.SetCustomTitleBar(this, AppTitleBar);
        if (!ExtendsContentIntoTitleBar)
        {
            AppTitleBar.Visibility = Visibility.Collapsed;
            TitleBarRow.Height = new GridLength(0);
        }
        ApplyLocalization();
        ConfigureWindow();
        ApplyTheme();

        Closed += (_, _) =>
        {
            _finished = true;
            _cts.Cancel();
        };
    }

    private void ApplyLocalization()
    {
        string title = LocalizationService.GetString("Acc_CaptchaWindowTitle");
        Title = title;
        WindowHeaderText.Text = title;
        StatusTextBlock.Text = LocalizationService.GetString("Acc_CaptchaHint");
        OpenExternalBtn.Content = LocalizationService.GetString("Acc_CaptchaOpenBrowser");
    }

    public static Task<AccountApiResult<T>?> ShowChallengeAsync<T>(
        AccountService accountService,
        AccountChallengeInfo challenge)
    {
        var tcs = new TaskCompletionSource<AccountApiResult<T>?>(TaskCreationOptions.RunContinuationsAsynchronously);
        var source = accountService.GetServiceBaseUri();
        var generation = accountService.LoginGeneration;
        var captcha = new Uri(source, challenge.CaptchaUrl);
        var poll = new Uri(source, challenge.PollUrl);
        if (new[] { captcha, poll }.Any(uri => !OfficialServers.IsAllowedOrigin(uri) ||
            uri.Fragment.Length != 0 || uri.GetLeftPart(UriPartial.Authority) != source.GetLeftPart(UriPartial.Authority)))
            return Task.FromResult<AccountApiResult<T>?>(null);
        var window = new CloudCaptchaWindow(captcha, async ct =>
        {
            if (source != accountService.GetServiceBaseUri() || generation != accountService.LoginGeneration)
            {
                tcs.TrySetResult(null);
                return null;
            }
            long started = Stopwatch.GetTimestamp();
            var result = await accountService.PollChallengeAsync<T>(challenge.PollUrl, challenge.ChallengeSecret, ct);
            ct.ThrowIfCancellationRequested();
            if (result.IsPending)
                return Stopwatch.GetElapsedTime(started) >= LongPollThreshold ? TimeSpan.Zero : PollInterval;
            if (result.HttpStatusCode == 0)
                return PollInterval;
            tcs.TrySetResult(result);
            return null;
        });
        window.Closed += (_, _) => tcs.TrySetResult(default);
        window.Activate();
        int expiresIn = challenge.ExpiresIn > 0 ? Math.Clamp(challenge.ExpiresIn, 30, 1800) : 300;
        window._cts.CancelAfter(TimeSpan.FromSeconds(expiresIn + 30));
        _ = window.RunPollLoopAsync(window._cts.Token);
        _ = window.InitializeAsync();
        return tcs.Task;
    }

    private void ConfigureWindow()
    {
        try
        {
            IntPtr hwnd = WinRT.Interop.WindowNative.GetWindowHandle(this);
            var windowId = Win32Interop.GetWindowIdFromWindow(hwnd);
            var appWindow = AppWindow.GetFromWindowId(windowId);
            if (appWindow == null) return;

            WindowManagerHelper.TrySetAppIcon(this);

            WindowManagerHelper.ResizeWithDpi(appWindow, this, 480, 560);
            WindowManagerHelper.CenterWindowOnScreen(appWindow, 480, 560);
            try
            {
                SystemBackdrop = new MicaBackdrop();
            }
            catch
            {
            }
        }
        catch
        {
        }
    }

    private void ApplyTheme()
    {
        try
        {
            var pref = App.Engine.SettingsService.Settings.UiTheme;
            RootGrid.RequestedTheme = pref switch
            {
                AppThemePreference.Light => ElementTheme.Light,
                AppThemePreference.Dark => ElementTheme.Dark,
                _ => ElementTheme.Default
            };

            bool isDark = pref == AppThemePreference.Dark ||
                          (pref == AppThemePreference.System &&
                           Application.Current.RequestedTheme == ApplicationTheme.Dark);
            ImmersiveWindowHelper.ApplyImmersiveFrame(this, isDark);
        }
        catch
        {
        }
    }

    private async Task InitializeAsync()
    {
        try
        {
            var origin = _captchaUri.GetLeftPart(UriPartial.Authority);
            var folder = System.IO.Path.Combine(App.Engine.SettingsService.DataDirectory, "Verification" + ServerTrust.Suffix(origin));
            var environment = await CoreWebView2Environment.CreateWithOptionsAsync(null, folder, null);
            await CaptchaWebView.EnsureCoreWebView2Async(environment);
            if (_finished) return;
            CaptchaWebView.CoreWebView2.Settings.AreDefaultContextMenusEnabled = false;
            CaptchaWebView.CoreWebView2.Settings.IsStatusBarEnabled = false;
            CaptchaWebView.CoreWebView2.Settings.AreDevToolsEnabled = false;
            CaptchaWebView.CoreWebView2.Settings.AreBrowserAcceleratorKeysEnabled = false;
            CaptchaWebView.CoreWebView2.NavigationStarting += OnNavigationStarting;
            CaptchaWebView.CoreWebView2.NavigationCompleted += (sender, args) =>
            {
                LoadingRing.IsActive = false;
                if (!_finished && args.IsSuccess && Uri.TryCreate(sender.Source, UriKind.Absolute, out var uri) &&
                    uri.AbsolutePath.StartsWith(_captchaUri.AbsolutePath + "/", StringComparison.Ordinal) &&
                    Uri.Compare(uri, _captchaUri, UriComponents.SchemeAndServer, UriFormat.SafeUnescaped, StringComparison.OrdinalIgnoreCase) == 0)
                    StatusTextBlock.Text = LocalizationService.GetString("Acc_CaptchaHint");
            };
            CaptchaWebView.Source = _captchaUri;
        }
        catch
        {
            if (_finished) return;
            LoadingRing.IsActive = false;
            StatusTextBlock.Text = LocalizationService.GetString("Acc_CaptchaLoadError");
        }
    }

    private bool IsAllowedNavigationUri(string rawUri)
    {
        if (string.Equals(rawUri, "about:blank", StringComparison.OrdinalIgnoreCase)) return true;
        if (!Uri.TryCreate(rawUri, UriKind.Absolute, out var uri)) return false;
        if (!OfficialServers.IsAllowedOrigin(uri))
        {
            return false;
        }

        if (uri.Scheme == _captchaUri.Scheme && string.Equals(uri.Host, _captchaUri.Host, StringComparison.OrdinalIgnoreCase) &&
            uri.Port == _captchaUri.Port)
        {
            return true;
        }

        if (uri.Scheme != Uri.UriSchemeHttps || !uri.IsDefaultPort) return false;
        string host = uri.Host.ToLowerInvariant();
        return host == "geetest.com" || host.EndsWith(".geetest.com", StringComparison.Ordinal) ||
               host == "geevisit.com" || host.EndsWith(".geevisit.com", StringComparison.Ordinal) ||
               host == "gsensebot.com" || host.EndsWith(".gsensebot.com", StringComparison.Ordinal);
    }

    private void OnNavigationStarting(CoreWebView2 sender, CoreWebView2NavigationStartingEventArgs args)
    {
        if (!IsAllowedNavigationUri(args.Uri))
        {
            args.Cancel = true;
            return;
        }

        if (Uri.TryCreate(args.Uri, UriKind.Absolute, out var targetUri) &&
            Uri.Compare(targetUri, _captchaUri, UriComponents.SchemeAndServer, UriFormat.SafeUnescaped,
                StringComparison.OrdinalIgnoreCase) == 0)
        {
            if (targetUri.AbsolutePath.EndsWith("/submit", StringComparison.OrdinalIgnoreCase))
            {
                StatusTextBlock.Text = LocalizationService.GetString("Acc_CaptchaSubmitting");
                LoadingRing.IsActive = true;
                return;
            }

            if (targetUri.AbsolutePath == ResultPath)
            {
                args.Cancel = true;
                StatusTextBlock.Text = LocalizationService.GetString("Acc_CaptchaSubmitting");
                LoadingRing.IsActive = true;
                if (!_resultNotificationReceived && !_finished)
                {
                    _resultNotificationReceived = true;
                    _pollWake.Release();
                }
            }
        }
    }

    private async Task RunPollLoopAsync(CancellationToken ct)
    {
        try
        {
            while (!ct.IsCancellationRequested && !_finished)
            {
                TimeSpan? delay = await _pollAsync(ct);
                if (delay is null) break;
                await _pollWake.WaitAsync(delay.Value, ct);
            }
        }
        catch (OperationCanceledException)
        {
        }
        finally
        {
            if (!_finished) Close();
        }
    }

    private void OnOpenInBrowserClick(object sender, RoutedEventArgs e)
    {
        try
        {
            Process.Start(new ProcessStartInfo
            {
                FileName = _captchaUri.ToString(),
                UseShellExecute = true
            });
            StatusTextBlock.Text = LocalizationService.GetString("Acc_CaptchaBrowserOpened");
        }
        catch
        {
        }
    }
}
