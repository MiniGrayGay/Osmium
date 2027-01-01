using System.Diagnostics;
using Microsoft.UI.Xaml;
using Microsoft.Windows.AppLifecycle;
using Osmium.App.Services;
using Osmium.App.Views;
using Osmium.Core.Models;
using Osmium.Core.Services;

namespace Osmium.App;

public enum LanguageRestartAction
{
    None,
    RestartingNow,
    DeferredUntilSessionEnds
}

public partial class App : Application
{
    public static App? CurrentApp
    {
        get;
        private set;
    }

    public static EngineService Engine
    {
        get;
        private set;
    } = null!;

    public static MainWindow? MainWindowInstance
    {
        get;
        private set;
    }

    public static bool RestartRequested => Volatile.Read(ref _restartRequested) != 0;
    public static bool IsPendingLanguageRestart => Volatile.Read(ref _pendingLanguageRestart) != 0;

    private static int _restartRequested;
    private static int _restartProcessLaunched;
    private static int _pendingLanguageRestart;

    // Several remote windows can be open at once (issue #28): one per controlled device.
    private readonly Dictionary<string, RemoteSessionWindow> _remoteWindows = new(StringComparer.Ordinal);
    private readonly HashSet<RemoteSessionWindow> _connectionWindows = [];
    private readonly Dictionary<string, long> _handledLoginStates = new(StringComparer.Ordinal);
    private readonly object _remoteWindowsLock = new();
    private readonly object _loginStatesLock = new();
    private static readonly object _pendingLoginTicketLock = new();
    private static (string Ticket, string State, Uri Server, long Expires)? _pendingLoginTicket;
    private int _executingRestart;

    public bool IsRemoteControlInProgress =>
        (Engine?.Coordinator.IsAnyRemoteSessionActive ?? false) || HasRemoteWindows;

    private bool HasRemoteWindows
    {
        get
        {
            lock (_remoteWindowsLock) return _remoteWindows.Count > 0 || _connectionWindows.Count > 0;
        }
    }

    internal RemoteSessionWindow[] GetRemoteWindows()
    {
        lock (_remoteWindowsLock) return _remoteWindows.Values.ToArray();
    }

    // A signed-in observer sees the same busy flag. Only our live session knows its mode.
    internal static string? LocalSessionBadge(AccountDeviceDto peer)
    {
        if (CurrentApp is not { } app || !peer.IsOnline) return null;
        string target = DeviceIdentity.NormalizeDeviceId(peer.DeviceId);
        if (target.Length == 0 || target == Engine.SettingsService.Identity.DeviceId) return null;
        if (!string.IsNullOrWhiteSpace(peer.ControllerDeviceId) &&
            DeviceIdentity.NormalizeDeviceId(peer.ControllerDeviceId) != Engine.SettingsService.Identity.DeviceId)
            return null;

        lock (app._remoteWindowsLock)
        {
            foreach (var (sessionId, window) in app._remoteWindows)
            {
                if (!string.IsNullOrEmpty(peer.ActiveSessionId) && sessionId != peer.ActiveSessionId) continue;
                if (window.SessionBadgeFor(target) is { } badge) return badge;
            }
        }
        return null;
    }

    internal static string DeviceStatusKey(AccountDeviceDto peer) =>
        LocalSessionBadge(peer) ?? (peer.IsBeingControlled ? "Status_Streaming" :
            peer.IsOnline ? "Status_Online" : "Status_Offline");

    internal bool IsRemoteClipboardWindow(IntPtr window) =>
        window != IntPtr.Zero && GetRemoteWindows().Any(session => session.OwnsClipboardWindow(window));

    internal Task<bool> DispatchClipboardAsync(Func<bool> action)
    {
        var queue = MainWindowInstance?.DispatcherQueue;
        if (queue == null) return Task.FromResult(false);
        if (queue.HasThreadAccess) return Task.FromResult(action());
        var result = new TaskCompletionSource<bool>(TaskCreationOptions.RunContinuationsAsynchronously);
        if (!queue.TryEnqueue(() =>
        {
            try { result.SetResult(action()); }
            catch (Exception ex) { result.SetException(ex); }
        })) result.SetResult(false);
        return result.Task;
    }

    private void CloseAllRemoteWindows()
    {
        RemoteSessionWindow[] windows;
        lock (_remoteWindowsLock)
        {
            windows = _remoteWindows.Values.Concat(_connectionWindows).ToArray();
            _remoteWindows.Clear();
            _connectionWindows.Clear();
        }

        foreach (var window in windows)
        {
            try
            {
                window.Close();
            }
            catch
            {
            }
        }
    }

    public App()
    {
        CurrentApp = this;
        InitializeComponent();
        UnhandledException += OnAppUnhandledException;
        if (StartupWindowsUpdate.StartupOffer != null)
        {
            InitializeUpdateAppearance();
            return;
        }
        Engine = new EngineService();
        LocalizationService.Initialize(Engine.SettingsService.Settings.Language);
        if (!NeedsServerSelection) InitializeEngine();

        if (Engine.SettingsService.Settings.UiTheme == AppThemePreference.Light)
            RequestedTheme = ApplicationTheme.Light;
        else if (Engine.SettingsService.Settings.UiTheme == AppThemePreference.Dark)
            RequestedTheme = ApplicationTheme.Dark;

        try
        {
            var appInstance = AppInstance.GetCurrent();
            appInstance.Activated += App_Activated;
        }
        catch
        {
        }
    }

    private static bool NeedsServerSelection =>
        Engine.SettingsService.Settings.ServerSelectionPending &&
        string.IsNullOrWhiteSpace(Engine.SettingsService.Settings.SignalingServerOverride) &&
        !Engine.AccountService.IsLoggedIn;

    private void InitializeEngine()
    {
        try
        {
            Engine.Signaling.RemoteUpdateRequested = QueueRemoteUpdate;
            if (StartupWindowsUpdate.StartupFailure is { } failure)
                Engine.Logging.Warn($"Startup update skipped: {failure}");
            Engine.Initialize(LocalizationService.GetString("Set_KeepAwake"));
        }
        catch (Exception ex)
        {
            Engine.Logging.Error($"Engine initialization exception: {ex}");
        }

        Engine.Coordinator.IsRemoteClipboardWindow = IsRemoteClipboardWindow;
        Engine.Coordinator.OnClipboardThread = DispatchClipboardAsync;
        Engine.Coordinator.Localizer = (key, args) => LocalizationService.Format(key, args);
        Engine.AccountService.Localizer = (key, args) => LocalizationService.Format(key, args);
        CrashReports.Start(Engine.AccountService);
    }

    private void App_Activated(object? sender, AppActivationArguments e)
    {
        if (MainWindowInstance == null && ServerSelectionWindow.TryActivate()) return;
        MainWindowInstance?.DispatcherQueue?.TryEnqueue(() =>
        {
            MainWindowInstance?.RestoreFromTray();
            var uri = Program.FindProtocolUri(e);
            if (uri == null) uri = ProtocolActivationHandoff.Take()?.Uri;
            if (uri == null) return;
            RouteActivation(uri);
            ProtocolActivationHandoff.Remove(uri);
        });
    }

    protected override void OnLaunched(LaunchActivatedEventArgs args)
    {
        if (StartupWindowsUpdate.StartupOffer is { } offer)
        {
            LaunchStartupUpdate(offer);
            return;
        }
        if (NeedsServerSelection)
        {
            ServerSelectionWindow.Open(initial: true, saved: () =>
            {
                InitializeEngine();
                OpenMainWindow(fromSelection: true);
            });
            return;
        }
        OpenMainWindow();
    }

    private void OpenMainWindow(bool fromSelection = false)
    {
        Helpers.StartupHelper.SyncExecutablePathIfEnabled();
        CrashReports.TrackView(typeof(MainWindow), CrashUiAction.Creating);
        var window = new MainWindow();
        MainWindowInstance = window;
        InitializeMessageCenter(window);
        InitializeBossKey(MainWindowInstance);
        Engine.Coordinator.LaunchRemoteSessionAsync = LaunchRemoteSessionWindowAsync;
        Engine.Coordinator.SolveRemoteCaptchaAsync = SolveRemoteCaptchaOnUiAsync;
        Engine.AccountService.SolveReadCaptchaAsync = SolveRemoteCaptchaOnUiAsync;
        Engine.Coordinator.RemoteSessionStateChanged += OnRemoteSessionStateChanged;
        bool signedInAtLaunch = Engine.AccountService.IsLoggedIn;
        _ = Engine.AccountService.InitializeOnStartupAsync();
        MainWindowInstance.Activated += (_, args) =>
        {
            TryShowUpdateAnnouncement();
            if (args.WindowActivationState != WindowActivationState.Deactivated)
                _ = MessageCenter?.RefreshAsync();
        };
        MainWindowInstance.Closed += (_, _) =>
        {
            Engine.Coordinator.RemoteSessionStateChanged -= OnRemoteSessionStateChanged;
            StopUpdateAnnouncements();
            StopMessageCenter(window);
            ServerSelectionWindow.Dismiss();
            NetworkDiagnosticsWindow.Dismiss();
            CloseAllRemoteWindows();

            Engine.Dispose();
        };

        var s = Engine.SettingsService.Settings;
        if (Program.LaunchedAtStartup && (s.CloseToTray || s.HideToTrayOnMinimize))
        {
            MainWindowInstance.HideToTray();
        }
        else
        {
            if (s.ShowLaunchAnimation && !signedInAtLaunch)
            {
                MainWindowInstance.ShowLaunchSplash();
            }
            MainWindowInstance.Activate();
            CrashReports.TrackView(typeof(MainWindow), CrashUiAction.Activated);
        }

        var activation = Program.InitialProtocolUri;
        if (fromSelection)
        {
            if (Osmium.Core.Network.OfficialServers.IsOfficial(s.SignalingServerUrl))
                activation ??= ProtocolActivationHandoff.Peek()?.Uri;
            else
            {
                activation = null;
                ProtocolActivationHandoff.Clear();
            }
        }
        if (activation is { } initialUri)
        {
            // Route cold-start links independently of splash and tray branches.
            MainWindowInstance.DispatcherQueue.TryEnqueue(() =>
            {
                RouteActivation(initialUri);
                ProtocolActivationHandoff.Remove(initialUri);
            });
        }

        _ = InputDriverSetup.InstallMissingOnLaunchAsync();
        if (!Program.StartupUpdateChecked) _ = CheckForUpdateAsync();
    }

    private bool RouteActivation(Uri? uri)
    {
        if (MainWindowInstance is not { } window || !OsmiumUrlSchema.TryParse(uri, out var route)) return false;

        window.RestoreFromTray();
        switch (route.Kind)
        {
            case OsmiumUrlRouteKind.Account:
                window.NavigateToAccount();
                break;
            case OsmiumUrlRouteKind.Login:
                if (route.Ticket != null && route.State != null && TryUseLoginState(route.State))
                    QueuePendingLoginTicket(route.Ticket, route.State);
                window.NavigateToAccount();
                break;
        }

        return true;
    }

    private bool TryUseLoginState(string state)
    {
        lock (_loginStatesLock)
        {
            var now = Environment.TickCount64;
            foreach (var key in _handledLoginStates.Where(pair => pair.Value <= now).Select(pair => pair.Key).ToArray())
                _handledLoginStates.Remove(key);
            return _handledLoginStates.Count < 128 && _handledLoginStates.TryAdd(state, now + 120000);
        }
    }

    internal static void QueuePendingLoginTicket(string ticket, string state)
    {
        lock (_pendingLoginTicketLock)
        {
            if (Engine.AccountService.IsLoggedIn) return;
            _pendingLoginTicket = (ticket, state, Engine.AccountService.GetServiceBaseUri(), Environment.TickCount64 + 120000);
        }
    }

    internal static (string Ticket, string State)? PeekPendingLoginTicket()
    {
        lock (_pendingLoginTicketLock)
        {
            if (_pendingLoginTicket is { } value && value.Expires > Environment.TickCount64 &&
                value.Server == Engine.AccountService.GetServiceBaseUri()) return (value.Ticket, value.State);
            _pendingLoginTicket = null;
            return null;
        }
    }

    internal static void ClearPendingLoginTicket(string? state = null)
    {
        lock (_pendingLoginTicketLock)
        {
            if (state == null || _pendingLoginTicket?.State == state) _pendingLoginTicket = null;
        }
    }

    public LanguageRestartAction RequestLanguageRestart(string targetLanguage)
    {
        string resolved = LocalizationService.ResolveLanguage(targetLanguage);
        if (string.Equals(resolved, LocalizationService.ActiveLanguage, StringComparison.OrdinalIgnoreCase))
        {
            Interlocked.Exchange(ref _pendingLanguageRestart, 0);
            return LanguageRestartAction.None;
        }

        if (IsRemoteControlInProgress)
        {
            Interlocked.Exchange(ref _pendingLanguageRestart, 1);
            Engine?.Logging.Info($"Deferred language restart to '{resolved}' until active remote control session ends");
            return LanguageRestartAction.DeferredUntilSessionEnds;
        }

        Interlocked.Exchange(ref _pendingLanguageRestart, 0);
        Engine?.Logging.Info($"Scheduling clean application restart to apply language '{resolved}'");
        ScheduleRestartNow(delayMs: 140);
        return LanguageRestartAction.RestartingNow;
    }

    private void OnRemoteSessionStateChanged()
    {
        TryExecutePendingRestartIfIdle();
        OnUpdateSessionStateChanged();
    }

    private void TryExecutePendingRestartIfIdle()
    {
        if (Volatile.Read(ref _pendingLanguageRestart) == 0) return;
        if (IsRemoteControlInProgress) return;

        if (Interlocked.CompareExchange(ref _pendingLanguageRestart, 0, 1) == 1)
        {
            Engine?.Logging.Info("Remote control session ended; executing pending language restart");
            ScheduleRestartNow(delayMs: 260);
        }
    }

    private void ScheduleRestartNow(int delayMs)
    {
        if (Interlocked.Exchange(ref _executingRestart, 1) != 0) return;

        _ = Task.Run(async () =>
        {
            try
            {
                if (delayMs > 0)
                {
                    await Task.Delay(delayMs);
                }

                var queue = MainWindowInstance?.DispatcherQueue;
                if (queue != null)
                {
                    if (!queue.TryEnqueue(ExecuteRestartOnUiThread))
                    {
                        ExecuteRestartFallback();
                    }
                }
                else
                {
                    ExecuteRestartFallback();
                }
            }
            catch
            {
                ExecuteRestartFallback();
            }
        });
    }

    private async void ExecuteRestartOnUiThread()
    {
        if (IsRemoteControlInProgress)
        {
            Interlocked.Exchange(ref _pendingLanguageRestart, 1);
            Interlocked.Exchange(ref _executingRestart, 0);
            return;
        }

        if (MainWindowInstance is { } main) await main.CloseFileTransferWindowsAsync();
        Interlocked.Exchange(ref _restartRequested, 1);

        _ = Task.Run(async () =>
        {
            await Task.Delay(1500);
            ExecuteRestartFallback();
        });

        try
        {
            AppInstance.GetCurrent().UnregisterKey();
        }
        catch
        {
        }

        try
        {
            CloseAllRemoteWindows();
        }
        catch
        {
        }

        try
        {
            MainWindowInstance?.ForceExit();
        }
        catch
        {
        }

        try
        {
            Engine?.Dispose();
        }
        catch
        {
        }

        try
        {
            Exit();
        }
        catch
        {
        }
    }

    private static void ExecuteRestartFallback()
    {
        Interlocked.Exchange(ref _restartRequested, 1);
        try
        {
            AppInstance.GetCurrent().UnregisterKey();
        }
        catch
        {
        }

        try
        {
            Engine?.Dispose();
        }
        catch
        {
        }

        LaunchRestartProcessOnce();
        Environment.Exit(0);
    }

    internal static void LaunchRestartProcessOnce()
    {
        if (Interlocked.Exchange(ref _restartProcessLaunched, 1) != 0) return;

        string? exePath = Environment.ProcessPath;
        if (string.IsNullOrWhiteSpace(exePath))
        {
            try
            {
                exePath = Process.GetCurrentProcess().MainModule?.FileName;
            }
            catch
            {
            }
        }

        if (string.IsNullOrWhiteSpace(exePath) || !File.Exists(exePath)) return;

        string args = $"restart --wait-pid {Environment.ProcessId}";
        try
        {
            Process.Start(new ProcessStartInfo
            {
                FileName = exePath,
                Arguments = args,
                WorkingDirectory = AppContext.BaseDirectory,
                UseShellExecute = true
            });
        }
        catch
        {
            try
            {
                Process.Start(new ProcessStartInfo
                {
                    FileName = exePath,
                    Arguments = args,
                    WorkingDirectory = AppContext.BaseDirectory,
                    UseShellExecute = false
                });
            }
            catch
            {
            }
        }
    }

    private Task<bool> SolveRemoteCaptchaOnUiAsync(AccountChallengeInfo challenge)
    {
        var tcs = new TaskCompletionSource<bool>(TaskCreationOptions.RunContinuationsAsynchronously);
        var queue = MainWindowInstance?.DispatcherQueue;
        if (queue == null)
        {
            tcs.TrySetResult(false);
            return tcs.Task;
        }

        queue.TryEnqueue(async () =>
        {
            try
            {
                var res = await CloudCaptchaWindow.ShowChallengeAsync<object>(Engine.AccountService, challenge);
                tcs.TrySetResult(res is { Ok: true });
            }
            catch
            {
                tcs.TrySetResult(false);
            }
        });

        return tcs.Task;
    }

    private void OnAppUnhandledException(object sender, Microsoft.UI.Xaml.UnhandledExceptionEventArgs e)
    {
        e.Handled = true;
        string? message = e.Message;
        Program.ReportFatalError("WinUI.UnhandledException", e.Exception ?? new Exception(message), showDialog: true,
            startup: MainWindowInstance == null, platformMessage: message);
        Environment.Exit(-1);
    }
}
