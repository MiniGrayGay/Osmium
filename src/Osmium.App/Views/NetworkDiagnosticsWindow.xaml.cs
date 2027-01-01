using Microsoft.UI.Windowing;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Osmium.App.Controls;
using Osmium.App.Helpers;
using Osmium.App.Services;
using Osmium.Core.Models;
using Osmium.Core.Network;
using Windows.ApplicationModel.DataTransfer;

namespace Osmium.App.Views;

public sealed partial class NetworkDiagnosticsWindow : Window
{
    private sealed class Callback<T>(Action<T> publish) : IProgress<T>
    {
        public void Report(T value) => publish(value);
    }

    private static NetworkDiagnosticsWindow? _active;
    private readonly Dictionary<NetworkTest, NetworkDiagnosticRow> _rows = new();
    private readonly List<NetworkDiagnosticRow> _nodes = new();
    private CancellationTokenSource? _work;
    private bool _closed;
    private bool _global;
    private int _relayTotal;
    private int _relayFinished;
    private bool _relayOnly;
    private bool _expandNew;
    private int _copyRevision;

    private static string T(string key) => LocalizationService.GetString("NetworkTest_" + key);
    private IEnumerable<NetworkDiagnosticRow> Rows => _rows.Values.Concat(_nodes);

    public static void Open()
    {
        if (_active is { } active)
        {
            active.Activate();
            return;
        }
        var window = new NetworkDiagnosticsWindow();
        _active = window;
        window.Activate();
        _ = window.RunAsync();
    }

    public static void Dismiss() => _active?.Close();

    private NetworkDiagnosticsWindow()
    {
        InitializeComponent();
        RootGrid.RequestedTheme = App.Engine.SettingsService.Settings.UiTheme switch
        {
            AppThemePreference.Dark => ElementTheme.Dark,
            AppThemePreference.Light => ElementTheme.Light,
            _ => ElementTheme.Default
        };
        Title = WindowHeaderText.Text = LocalizationService.GetString("ServerPlan_Details");
        ChecksTitle.Text = T("Checks");
        Heading.Text = T("Testing");
        foreach (var test in Enum.GetValues<NetworkTest>())
        {
            var row = test == NetworkTest.Relays ? RelaySummary : new NetworkDiagnosticRow();
            if (row != RelaySummary) Checks.Children.Add(row);
            row.Configure(T(test.ToString()), test is not (NetworkTest.Access or NetworkTest.Relays));
            row.Toggled += RowToggled;
            _rows.Add(test, row);
        }
        ExpandButton.Content = T("ExpandAll");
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
            GaugeHost.MaxHeight = Math.Clamp(args.Size.Height * .22, 108, 182);
            NoticeHost.MaxHeight = Math.Clamp(args.Size.Height * .30, 80, 168);
            ImmersiveWindowHelper.SyncContentBridges(this);
        };
        WindowManagerHelper.ResizeWithDpi(AppWindow, this, 626, 824);
        if (DisplayArea.GetFromWindowId(AppWindow.Id, DisplayAreaFallback.Primary) is { } display)
        {
            var workArea = display.WorkArea;
            var size = AppWindow.Size;
            if (size.Width > workArea.Width || size.Height > workArea.Height)
                AppWindow.Resize(new Windows.Graphics.SizeInt32(Math.Min(size.Width, workArea.Width),
                    Math.Min(size.Height, workArea.Height)));
        }
        WindowManagerHelper.CenterWindowOnScreen(AppWindow, 626, 824);
        Closed += (_, _) =>
        {
            _closed = true;
            _active = null;
            _work?.Cancel();
        };
    }

    private void ApplyFrame() =>
        ImmersiveWindowHelper.ApplyImmersiveFrame(this, RootGrid.ActualTheme == ElementTheme.Dark);

    private async Task RunAsync(bool relayOnly = false, bool all = false)
    {
        if (_closed || _work != null) return;
        if (all && !App.Engine.Signaling.IsAccountAuthenticated)
        {
            Warn(T(App.Engine.Signaling.IsTransportRegistered ? "LoginHelp" : "DisconnectedHelp"));
            return;
        }
        using var work = new CancellationTokenSource();
        _work = work;
        _relayOnly = relayOnly;
        _relayTotal = _relayFinished = 0;
        _global = all;
        _copyRevision++;
        Notice.IsOpen = false;
        NoticeHost.Visibility = Visibility.Collapsed;
        RelayRows.Children.Clear();
        _nodes.Clear();
        if (!relayOnly)
        {
            _expandNew = false;
            Scroller.ChangeView(null, 0, null, true);
            foreach (var row in _rows.Values)
            {
                row.ShowReport(null);
                row.SetExpanded(false);
            }
        }
        RelaySummary.Configure(T(all ? "AllRelays" : "Relays"), false);
        Heading.Text = T(relayOnly ? "RelaysRunning" : "Testing");
        Gauge.SetProgress(0);
        UpdateActions();
        UpdateExpand();

        void Post(Action update)
        {
            void Apply()
            {
                if (_closed || _work != work || work.IsCancellationRequested) return;
                update();
                UpdateProgress();
            }
            if (DispatcherQueue.HasThreadAccess) Apply();
            else DispatcherQueue.TryEnqueue(Apply);
        }

        var tests = new Callback<NetworkTestReport>(report => Post(() => _rows[report.Test].ShowReport(report)));
        var nodes = new Callback<RelayDiagnosticResult>(node => Post(() => ShowNode(node)));
        async Task CheckRelaysAsync()
        {
            var report = await App.Engine.Signaling.DiagnoseRelaysAsync(all, nodes, work.Token);
            Post(() =>
            {
                RelaySummary.SetSubtitle(null);
                RelaySummary.ShowReport(report);
            });
        }

        try
        {
            await Task.WhenAll(relayOnly ? Task.CompletedTask : ServerProbe.RunDiagnosticsAsync(tests, work.Token),
                CheckRelaysAsync());
        }
        catch (OperationCanceledException) when (work.IsCancellationRequested) { }
        catch (Exception)
        {
            if (!_closed && _work == work) FinishPending(NetworkVerdict.Failed, "Failed", "Check interrupted.");
        }
        if (_closed || _work != work) return;
        _work = null;
        FinishPending(NetworkVerdict.Failed, "Failed", "No result was received.");
        Heading.Text = T("Complete");
        Gauge.SetProgress(1);
        UpdateActions();
        var issues = _rows.Where(entry => (!relayOnly || entry.Key == NetworkTest.Relays) &&
            entry.Value.Report?.IsProblem == true).ToList();
        if (issues.Count > 0)
        {
            var detail = issues.Any(entry => entry.Value.Report?.Label == "Certificate")
                ? LocalizationService.GetString("ServerPlan_CertHelp")
                : issues.Any(entry => entry.Key != NetworkTest.Relays) ? T("Help") : T(RelaySummary.Report?.Label switch
                {
                    "Login" => "LoginHelp", "Disconnected" => "DisconnectedHelp", _ => "RelayHelp"
                });
            Warn(detail);
        }
    }

    private void ShowNode(RelayDiagnosticResult node)
    {
        _relayTotal = Math.Max(_relayTotal, Math.Max(node.Index + 1, node.Expected));
        if (node.Report.Verdict != NetworkVerdict.Running) _relayFinished++;
        if (node.Index == _nodes.Count)
        {
            var row = new NetworkDiagnosticRow();
            var region = string.IsNullOrEmpty(node.Region) ? T("UnknownRegion") : node.Region;
            row.Configure(node.Name, true, _global && node.Candidate ? region + " - " + T("Candidate") : region);
            row.SetExpanded(_expandNew);
            row.Toggled += RowToggled;
            _nodes.Add(row);
            RelayRows.Children.Add(row);
            UpdateExpand();
        }
        if ((uint)node.Index < (uint)_nodes.Count) _nodes[node.Index].ShowReport(node.Report);
    }

    private void UpdateProgress()
    {
        double fraction = _relayTotal == 0 ? 0 : (double)_relayFinished / _relayTotal;
        if (RelaySummary.Report == null && _nodes.Count > 0)
            RelaySummary.SetSubtitle($"{_relayFinished}/{_nodes.Count}");
        double value = _relayOnly ? fraction :
            (_rows.Values.Count(row => row.Report != null) + (RelaySummary.Report == null ? fraction : 0)) / _rows.Count;
        Gauge.SetProgress(Math.Min(.99, value));
    }

    private void FinishPending(NetworkVerdict verdict, string label, string log)
    {
        foreach (var (test, row) in _rows)
            if (row.Report is null or { Verdict: NetworkVerdict.Running }) row.ShowReport(new(test, verdict, label, log));
        foreach (var row in _nodes)
            if (row.Report is null or { Verdict: NetworkVerdict.Running })
                row.ShowReport(new(NetworkTest.Relays, verdict, label, log));
        RelaySummary.SetSubtitle(null);
    }

    private void Stop()
    {
        var work = _work;
        _work = null;
        work?.Cancel();
        FinishPending(NetworkVerdict.Skipped, "Stopped", "Stopped by the user.");
        Heading.Text = T("Stopped");
        UpdateActions();
    }

    private void UpdateActions()
    {
        bool busy = _work != null;
        RetryButton.Content = T(busy ? "Stop" : "Retry");
        CopyButton.Content = T("Copy");
        CopyButton.IsEnabled = !busy;
        GlobalButton.IsEnabled = !busy || _relayOnly;
        GlobalButton.Content = T(busy && _relayOnly ? "Stop" : _global ? "RunCandidates" : "RunGlobal");
    }

    private void Retry_Click(object sender, RoutedEventArgs e)
    {
        if (_work != null) Stop();
        else _ = RunAsync();
    }

    private void Global_Click(object sender, RoutedEventArgs e)
    {
        if (_work != null) Stop();
        else _ = RunAsync(relayOnly: true, all: !_global);
    }

    private void Warn(string message)
    {
        Notice.Title = T("Problems");
        Notice.Message = message;
        NoticeHost.Visibility = Visibility.Visible;
        Notice.IsOpen = true;
    }

    private void Notice_Closed(InfoBar sender, InfoBarClosedEventArgs args)
    {
        if (!Notice.IsOpen) NoticeHost.Visibility = Visibility.Collapsed;
    }

    private void UpdateExpand() => ExpandButton.Content = T(Rows.All(row => row.Expanded) ? "CollapseAll" : "ExpandAll");

    private void RowToggled()
    {
        _expandNew = Rows.All(row => row.Expanded);
        UpdateExpand();
    }

    private void Expand_Click(object sender, RoutedEventArgs args)
    {
        _expandNew = !Rows.All(row => row.Expanded);
        foreach (var row in Rows) row.SetExpanded(_expandNew);
        UpdateExpand();
    }

    private async void Copy_Click(object sender, RoutedEventArgs args)
    {
        int revision = ++_copyRevision;
        try
        {
            var log = Rows.Select(row => row.Report).OfType<NetworkTestReport>()
                .Select(report => $"[{report.Verdict}] {report.Log}");
            var package = new DataPackage();
            package.SetText("Osmium network diagnostics\n\n" + string.Join("\n\n", log));
            Clipboard.SetContent(package);
            CopyButton.Content = T("Copied");
        }
        catch (Exception)
        {
            Warn(T("CopyFailed"));
            return;
        }
        await Task.Delay(TimeSpan.FromSeconds(2));
        if (!_closed && revision == _copyRevision) CopyButton.Content = T("Copy");
    }
}
