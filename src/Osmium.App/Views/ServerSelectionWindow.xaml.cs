using System.Net.NetworkInformation;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Osmium.App.Helpers;
using Osmium.App.Services;
using Osmium.Core.Models;
using Osmium.Core.Network;

namespace Osmium.App.Views;

public sealed partial class ServerSelectionWindow : Window
{
    private static ServerSelectionWindow? _active;
    private readonly bool _initial;
    private readonly Action? _saved;
    private readonly CancellationTokenSource _lifetime = new();
    private CancellationTokenSource? _probe;
    private Task<ServerComparison>? _pending;
    private ServerComparison? _result;
    private ContentDialog? _dialog;
    private TaskCompletionSource<bool>? _confirmation;
    private int _networkRevision;
    private bool _choosing;
    private bool _committed;
    private bool _closed;

    private static string T(string key) => LocalizationService.GetString("ServerPlan_" + key);

    public static void Open(bool initial = false, Action? saved = null)
    {
        if (TryActivate()) return;
        var window = new ServerSelectionWindow(initial, saved);
        _active = window;
        window.Activate();
        window.Refresh();
    }

    public static bool TryActivate()
    {
        if (_active is not { } current) return false;
        return current.DispatcherQueue.TryEnqueue(() =>
        {
            if (!current._closed) current.Activate();
        });
    }

    public static void Dismiss() => _active?.Close();

    private ServerSelectionWindow(bool initial, Action? saved)
    {
        _initial = initial;
        _saved = saved;
        InitializeComponent();
        var settings = App.Engine.SettingsService.Settings;
        RootGrid.RequestedTheme = settings.UiTheme switch
        {
            AppThemePreference.Dark => ElementTheme.Dark,
            AppThemePreference.Light => ElementTheme.Light,
            _ => ElementTheme.Default
        };
        Title = Heading.Text = T(initial ? "Title" : "Change");
        WindowHeaderText.Text = T("Summary");
        Subtitle.Text = T("Subtitle");
        RetryButton.Content = T("Retry");
        BackButton.Content = T("Back");
        ProceedButton.Content = T("Proceed");
        DetailsButton.Content = T("Details");
        CustomButton.Content = T("Custom");
        Limited.Content = T("Limited");
        CopyButton.Content = T("Copy");
        RulesButton.Content = T("Rules");
        string? current = initial ? null : OfficialServers.Official(settings.SignalingServerUrl);
        OptimizedCard.Configure(OfficialServers.Optimized, current == OfficialServers.Optimized, Choose);
        InternationalCard.Configure(OfficialServers.International, current == OfficialServers.International, Choose);
        ImmersiveWindowHelper.SetCustomTitleBar(this, AppTitleBar);
        if (!ExtendsContentIntoTitleBar)
        {
            AppTitleBar.Visibility = Visibility.Collapsed;
            TitleBarRow.Height = new GridLength(0);
        }
        try { SystemBackdrop = new MicaBackdrop(); } catch { }
        ApplyFrame();
        RootGrid.ActualThemeChanged += (_, _) => ApplyFrame();
        Activated += (_, _) => ImmersiveWindowHelper.SyncContentBridges(this);
        SizeChanged += (_, args) =>
        {
            NoticeHost.MaxHeight = Math.Max(100, args.Size.Height - 90);
            ImmersiveWindowHelper.SyncContentBridges(this);
        };
        WindowManagerHelper.ResizeWithDpi(AppWindow, this, 846, 594);
        WindowManagerHelper.CenterWindowOnScreen(AppWindow, 846, 594);
        Closed += OnClosed;
        NetworkChange.NetworkAddressChanged += OnNetworkChanged;
    }

    private void OnClosed(object sender, WindowEventArgs args)
    {
        _closed = true;
        _active = null;
        NetworkChange.NetworkAddressChanged -= OnNetworkChanged;
        _lifetime.Cancel();
        _probe?.Dispose();
        _lifetime.Dispose();
        _confirmation?.TrySetResult(false);
        _dialog?.Hide();
        if (_initial && !_committed)
        {
            App.Engine.Dispose();
            Application.Current.Exit();
        }
    }

    private void ApplyFrame() =>
        ImmersiveWindowHelper.ApplyImmersiveFrame(this, RootGrid.ActualTheme == ElementTheme.Dark);

    private void Plans_SizeChanged(object sender, SizeChangedEventArgs args)
    {
        bool compact = args.NewSize.Width < 650;
        Grid.SetColumnSpan(OptimizedCard, compact ? 2 : 1);
        Grid.SetColumnSpan(InternationalCard, compact ? 2 : 1);
        Grid.SetColumn(InternationalCard, compact ? 0 : 1);
        Grid.SetRow(InternationalCard, compact ? 1 : 0);
        Plans.RowSpacing = compact ? 14 : 0;
        Grid.SetRow(CustomButton, args.NewSize.Width < 480 ? 1 : 0);
        AdviceActions.Orientation = args.NewSize.Width < 350 ? Orientation.Vertical : Orientation.Horizontal;
    }

    private void OnNetworkChanged(object? sender, EventArgs args)
    {
        int revision = Interlocked.Increment(ref _networkRevision);
        DispatcherQueue.TryEnqueue(async () =>
        {
            if (_closed) return;
            try { await Task.Delay(900, _lifetime.Token); }
            catch (OperationCanceledException) { return; }
            if (_closed || revision != Volatile.Read(ref _networkRevision)) return;
            if (_choosing) _confirmation?.TrySetResult(false);
            else Refresh();
        });
    }

    private void Retry_Click(object sender, RoutedEventArgs e) => Refresh();

    private async void Refresh()
    {
        if (_closed || _choosing) return;
        _probe?.Cancel();
        _probe?.Dispose();
        _probe = CancellationTokenSource.CreateLinkedTokenSource(_lifetime.Token);
        var token = _probe.Token;
        _result = null;
        _details.Clear();
        _measuringDetails = false;
        _pending = CompareAsync(token);
        _edges.Clear();
        _ = MeasureCardAsync(OptimizedCard, OfficialServers.Optimized, token);
        _ = MeasureCardAsync(InternationalCard, OfficialServers.International, token);
        HideNotice();
        Render();
        try
        {
            var result = await _pending;
            if (token.IsCancellationRequested) return;
            _result = result with { Limited = Limited.IsChecked == true };
            Render();
            if (Diagnostics.Visibility == Visibility.Visible) MeasureDetails();
        }
        catch (Exception) when (token.IsCancellationRequested) { }
    }

    private static async Task<ServerComparison> CompareAsync(CancellationToken token)
    {
        try { return await ServerProbe.CompareAsync(token); }
        catch (Exception) when (!token.IsCancellationRequested)
        {
            return new ServerComparison(
                new ServerHealth(OfficialServers.Optimized, ServerRegion.Unknown, false, [], ServerFailure.Network),
                new ServerHealth(OfficialServers.International, ServerRegion.Unknown, false, [], ServerFailure.Network), []);
        }
    }

    private void Render()
    {
        var result = _result;
        var best = result?.Recommended?.Origin;
        OptimizedCard.Update(result?.Optimized, best == OfficialServers.Optimized);
        InternationalCard.Update(result?.International, best == OfficialServers.International);
        bool pending = result == null;
        Progress.IsIndeterminate = pending;
        Progress.Opacity = pending ? 1 : 0;
        RetryButton.IsEnabled = !pending;
        DetailsButton.IsEnabled = !pending;
        CopyButton.IsEnabled = !pending;
        RulesButton.Visibility = result?.RoutedAbroad == true ? Visibility.Visible : Visibility.Collapsed;
        if (_confirmation == null && !_choosing && result != null)
        {
            var help = Help(result);
            if (help.Length > 0) ShowNotice(T("Restricted"), help, InfoBarSeverity.Warning);
        }
        RenderDiagnostics();
    }

    private static string Help(ServerComparison result)
    {
        foreach (var health in new[] { result.Optimized, result.International })
        {
            string? key = health.Failure switch
            {
                ServerFailure.HostMismatch => "MismatchHelp",
                ServerFailure.Cert => "CertHelp",
                ServerFailure.Tls or ServerFailure.Verify => "Unsafe",
                ServerFailure.Redirect => "PortalHelp",
                _ => null
            };
            if (key != null) return new Uri(health.Origin).Host + " - " + T(key);
        }
        return !result.Optimized.Available && !result.International.Available ? T("Offline") : string.Empty;
    }

    private void Limited_Click(object sender, RoutedEventArgs e)
    {
        if (_result == null) return;
        _result = _result with { Limited = Limited.IsChecked == true };
        Render();
    }

    private void HideNotice()
    {
        Notice.IsOpen = false;
        NoticeHost.Visibility = Visibility.Collapsed;
        AdviceActions.Visibility = Visibility.Collapsed;
    }

    private void Notice_Closed(InfoBar sender, InfoBarClosedEventArgs args)
    {
        if (!sender.IsOpen) NoticeHost.Visibility = Visibility.Collapsed;
    }

    private void ShowNotice(string title, string message, InfoBarSeverity severity, bool confirm = false)
    {
        Notice.Title = title;
        Notice.Message = message;
        Notice.Severity = severity;
        Notice.IsClosable = !confirm;
        AdviceActions.Visibility = confirm ? Visibility.Visible : Visibility.Collapsed;
        NoticeHost.Visibility = Visibility.Visible;
        Notice.IsOpen = true;
        DispatcherQueue.TryEnqueue(() =>
        {
            if (_closed || !Notice.IsOpen) return;
            NoticeHost.ChangeView(null, 0, null, true);
            if (confirm) BackButton.Focus(FocusState.Programmatic);
        });
    }

    private void Back_Click(object sender, RoutedEventArgs e) => _confirmation?.TrySetResult(false);

    private void Proceed_Click(object sender, RoutedEventArgs e) => _confirmation?.TrySetResult(true);

    private async Task<bool> ConfirmSelectionAsync(ServerComparison result, string target)
    {
        var selected = target == result.Optimized.Origin ? result.Optimized : result.International;
        var advice = result.Advice(target);
        string title;
        string message;
        if (!selected.Available)
        {
            title = T((selected.Failure ?? ServerFailure.Network).ToString());
            string key = selected.Failure switch
            {
                ServerFailure.HostMismatch => "MismatchHelp",
                ServerFailure.Cert => "CertHelp",
                ServerFailure.Tls or ServerFailure.Verify => "Unsafe",
                ServerFailure.Redirect => "PortalHelp",
                _ => !result.Optimized.Available && !result.International.Available
                    ? "Offline" : "WarnUnavailableBody"
            };
            message = new Uri(target).Host + " - " + T(key);
        }
        else if (advice.HasValue)
        {
            string key = advice switch
            {
                ServerAdvice.International => "WarnIntl",
                ServerAdvice.Restricted => "Restricted",
                _ => "Warn" + advice
            };
            title = T(key);
            message = T(key + "Body");
        }
        else return true;
        _confirmation = new(TaskCreationOptions.RunContinuationsAsynchronously);
        try
        {
            ShowNotice(title, message, selected.Unsafe ? InfoBarSeverity.Error : InfoBarSeverity.Warning, true);
            return await _confirmation.Task;
        }
        finally
        {
            _confirmation = null;
            if (!_closed) HideNotice();
        }
    }

    private void Custom_Click(object sender, RoutedEventArgs e) => Choose(null);

    private async Task<string?> CustomAsync()
    {
        var address = App.Engine.SettingsService.Settings.SignalingServerUrl;
        var input = new TextBox
        {
            Text = OfficialServers.IsOfficial(address) ? string.Empty : address,
            Header = new TextBlock { Text = T("CustomHint"), TextWrapping = TextWrapping.Wrap },
            MaxLength = 256,
            MinWidth = 238,
            IsSpellCheckEnabled = false
        };
        var https = new ToggleSwitch
        {
            Header = T("UseHttps"),
            IsOn = !address.StartsWith("http://", StringComparison.OrdinalIgnoreCase)
        };
        bool editing = false;
        https.Toggled += (_, _) =>
        {
            if (editing) return;
            var text = input.Text.Trim();
            var prefix = text.IndexOf("://", StringComparison.Ordinal);
            if (prefix >= 0) text = text[(prefix + 3)..];
            input.Text = (https.IsOn ? "https://" : "http://") + text;
            input.SelectionStart = input.Text.Length;
        };
        input.TextChanged += (_, _) =>
        {
            var text = input.Text.Trim();
            if (!text.Contains("://", StringComparison.Ordinal)) return;
            editing = true;
            https.IsOn = !text.StartsWith("http://", StringComparison.OrdinalIgnoreCase);
            editing = false;
        };
        var error = new TextBlock
        {
            Text = T("InvalidAddress"), TextWrapping = TextWrapping.Wrap, Visibility = Visibility.Collapsed
        };
        _dialog = new ContentDialog
        {
            XamlRoot = RootGrid.XamlRoot,
            RequestedTheme = RootGrid.ActualTheme,
            Title = T("CustomTitle"),
            Content = new StackPanel { Spacing = 8, Children = { input, https, error } },
            PrimaryButtonText = T("Select"),
            CloseButtonText = T("Cancel")
        };
        string? value = null;
        _dialog.PrimaryButtonClick += (_, args) =>
        {
            var text = input.Text.Trim();
            if (!https.IsOn && !text.Contains("://", StringComparison.Ordinal)) text = "http://" + text;
            if (OfficialServers.TryNormalize(text, out var normalized)) value = normalized;
            else
            {
                args.Cancel = true;
                error.Visibility = Visibility.Visible;
            }
        };
        return await _dialog.ShowAsync() == ContentDialogResult.Primary ? value : null;
    }

    private void ShowError(string key)
    {
        ShowNotice(T("Change"), T(key), InfoBarSeverity.Error);
    }

    private async void Choose(string? address)
    {
        if (_closed || _choosing) return;
        _choosing = true;
        int revision = Volatile.Read(ref _networkRevision);
        HideNotice();
        OptimizedCard.IsEnabled = InternationalCard.IsEnabled = Actions.IsHitTestVisible = Limited.IsEnabled = false;
        try
        {
            string? target = address ?? await CustomAsync();
            if (target == null || _closed) return;
            if (OfficialServers.Official(target) is { } official && _pending != null)
            {
                target = official;
                var result = _result ?? (await _pending) with { Limited = Limited.IsChecked == true };
                if (_closed) return;
                if (!await ConfirmSelectionAsync(result, target)) return;
                if (_closed || revision != Volatile.Read(ref _networkRevision)) return;
            }
            string? serverKey = null;
            if (!OfficialServers.IsOfficial(target))
            {
                var known = App.Engine.SettingsService.KnownServerKey(target);
                if (string.IsNullOrEmpty(known))
                {
                    _confirmation = new(TaskCreationOptions.RunContinuationsAsynchronously);
                    try
                    {
                        var warning = target.StartsWith("http://", StringComparison.OrdinalIgnoreCase)
                            ? T("HttpWarning") : T("PrivateWarning");
                        ShowNotice(T("CustomTitle"), target + "\n" + warning, InfoBarSeverity.Warning, true);
                        if (!await _confirmation.Task || _closed) return;
                    }
                    finally
                    {
                        _confirmation = null;
                        if (!_closed) HideNotice();
                    }
                }
                try
                {
                    serverKey = await ServerTrust.VerifyAsync(target, known, CancellationToken.None, enrolling: true);
                }
                catch
                {
                    if (!_closed) ShowNotice(T("Verify"), T("IdentityError"), InfoBarSeverity.Error);
                    return;
                }
                if (_closed) return;
            }
            if (revision != Volatile.Read(ref _networkRevision) || !SaveSelection(target, serverKey)) return;
            _committed = true;
            _saved?.Invoke();
            Close();
        }
        catch (Exception ex)
        {
            if (_closed) return;
            App.Engine.Logging.Warn($"Server selection: {ex.GetType().Name}");
            ShowError("SaveError");
        }
        finally
        {
            _dialog = null;
            _choosing = false;
            if (!_closed)
            {
                OptimizedCard.IsEnabled = InternationalCard.IsEnabled = Actions.IsHitTestVisible = Limited.IsEnabled = true;
                if (revision != Volatile.Read(ref _networkRevision)) Refresh();
            }
        }
    }

    private bool SaveSelection(string target, string? serverKey)
    {
        var engine = App.Engine;
        var service = engine.SettingsService;
        var settings = service.Settings;
        var current = settings.SignalingServerUrl;
        bool changed = !string.Equals(current, target, StringComparison.OrdinalIgnoreCase);
        if (!_initial && !changed) return true;
        if (!_initial && (engine.Coordinator.IsAnyRemoteSessionActive || App.CurrentApp?.IsRemoteControlInProgress == true))
        {
            ShowError("Busy");
            return false;
        }
        if (!engine.SelectServer(target, serverKey, _initial))
        {
            ShowError("SaveError");
            return false;
        }
        if (ServerTrust.Domain(current) != ServerTrust.Domain(target))
        {
            App.ClearPendingLoginTicket();
            ProtocolActivationHandoff.Clear();
        }
        return true;
    }
}
