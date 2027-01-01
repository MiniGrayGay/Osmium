using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Automation;
using Microsoft.UI.Xaml.Controls;
using Osmium.App.Services;
using Osmium.Core.Network;

namespace Osmium.App.Controls;

public sealed partial class ServerPlanCard : UserControl
{
    private string _origin = string.Empty;
    private Action<string>? _select;
    private bool _current;

    public ServerPlanCard() => InitializeComponent();

    private static string T(string key) => LocalizationService.GetString("ServerPlan_" + key);

    public void Configure(string origin, bool current, Action<string> select)
    {
        _origin = origin;
        _current = current;
        _select = select;
        bool international = origin == OfficialServers.International;
        NameLabel.Text = T(international ? "International" : "Optimized");
        AddressLabel.Text = new Uri(origin).Host;
        DescriptionLabel.Text = T(international ? "InternationalDetail" : "OptimizedDetail");
        TcpLabel.Text = T("TcpPing");
        PingLabel.Text = T("Ping");
        EdgeRegionLabel.Text = T("EdgeRegion");
        ResponseLabel.Text = T("Response");
        SelectButton.Content = T(current ? "Current" : "Select");
        AutomationProperties.SetName(SelectButton, $"{SelectButton.Content} - {NameLabel.Text}");
        SelectButton.IsEnabled = !current;
    }

    public void Update(ServerHealth? health, bool recommended)
    {
        SelectButton.Style = recommended && !_current ? (Style)Application.Current.Resources["AccentButtonStyle"] : null;
        LatencyLabel.Text = health switch
        {
            null => T("CheckingShort"),
            { Available: true, Latency: int ms } => $"{ms} {T("Ms")}",
            { Failure: { } reason } => T(reason.ToString()),
            _ => T("UnknownDelay")
        };
    }

    public void ShowEdge(EdgeMetrics? edge)
    {
        string? status = EdgeMessage(edge);
        EdgeStatus.Text = status ?? "";
        EdgeStatus.Visibility = status == null ? Visibility.Collapsed : Visibility.Visible;
        var visibility = status == null ? Visibility.Visible : Visibility.Collapsed;
        TcpLabel.Visibility = TcpValue.Visibility = PingLabel.Visibility = PingValue.Visibility = visibility;
        EdgeRegionLabel.Visibility = EdgeRegionValue.Visibility = visibility;
        if (status != null) return;
        TcpValue.Text = Metric(edge, edge?.TcpMs);
        PingValue.Text = Metric(edge, edge?.PingMs, true);
        EdgeRegionLabel.Text = EdgeLabel(edge);
        EdgeRegionValue.Text = edge == null ? T("CheckingShort") : edge.Region ?? T("Unknown");
    }

    private static string? EdgeMessage(EdgeMetrics? edge) => edge?.Source switch
    {
        EdgeSource.Indirect => T("EdgeIndirect"),
        EdgeSource.Unverified => T("EdgeUnverified"),
        _ => null
    };

    private static string EdgeLabel(EdgeMetrics? edge) =>
        T(edge?.Source == EdgeSource.Candidate ? "EdgeCandidate" : "EdgeRegion");

    private static string Metric(EdgeMetrics? edge, int? value, bool icmp = false) => edge == null ? T("CheckingShort")
        : value.HasValue ? $"{value} {T("Ms")}" : T(icmp && edge.EchoAttempted ? "PingNoReply" : "MetricUnavailable");

    internal static string EdgeSummary(EdgeMetrics edge) => EdgeMessage(edge) ??
        $"{T("TcpPing")}  {Metric(edge, edge.TcpMs)}      {T("Ping")}  {Metric(edge, edge.PingMs, true)}\n" +
        $"{EdgeLabel(edge)}  {edge.Region ?? T("Unknown")}";

    private void Select_Click(object sender, RoutedEventArgs e) => _select?.Invoke(_origin);
}
