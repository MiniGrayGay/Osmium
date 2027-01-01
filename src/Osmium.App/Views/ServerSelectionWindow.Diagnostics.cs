using System.Net.Sockets;
using System.Text;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Osmium.App.Controls;
using Osmium.Core.Network;
using Windows.ApplicationModel.DataTransfer;

namespace Osmium.App.Views;

public sealed partial class ServerSelectionWindow
{
    private readonly Dictionary<(string, AddressFamily), AddressFamilyCheck> _details = [];
    private bool _measuringDetails;
    private readonly Dictionary<string, EdgeMetrics> _edges = [];

    private async Task MeasureCardAsync(ServerPlanCard card, string origin, CancellationToken token)
    {
        card.ShowEdge(null);
        var metrics = await ServerProbe.MeasureEdgeAsync(origin, token);
        if (_closed || token.IsCancellationRequested) return;
        _edges[origin] = metrics;
        card.ShowEdge(metrics);
        RenderDiagnostics();
    }

    private void Details_Click(object sender, RoutedEventArgs e)
    {
        bool show = Diagnostics.Visibility != Visibility.Visible;
        Diagnostics.Visibility = show ? Visibility.Visible : Visibility.Collapsed;
        DetailsButton.Content = T(show ? "Hide" : "Details");
        if (!show) return;
        RenderDiagnostics();
        MeasureDetails();
        Diagnostics.StartBringIntoView();
    }

    private async void MeasureDetails()
    {
        if (_measuringDetails || _result == null || _probe == null || _details.Count != 0) return;
        _measuringDetails = true;
        var token = _probe.Token;
        try
        {
            await Task.WhenAll(
                MeasureAsync(OfficialServers.Optimized, AddressFamily.InterNetwork),
                MeasureAsync(OfficialServers.Optimized, AddressFamily.InterNetworkV6),
                MeasureAsync(OfficialServers.International, AddressFamily.InterNetwork),
                MeasureAsync(OfficialServers.International, AddressFamily.InterNetworkV6));
        }
        catch (Exception) when (token.IsCancellationRequested) { }
        finally
        {
            if (!token.IsCancellationRequested) _measuringDetails = false;
        }

        async Task MeasureAsync(string origin, AddressFamily family)
        {
            var result = await ServerProbe.DetailsAsync(origin, family, token);
            if (token.IsCancellationRequested) return;
            _details[(origin, family)] = result;
            RenderDiagnostics();
        }
    }

    private static string TimeLabel(long? value) => value.HasValue ? $"{value} {T("Ms")}" : "-";

    private void RenderDiagnostics()
    {
        if (Diagnostics.Visibility != Visibility.Visible) return;
        if (_result is not { } result)
        {
            DiagnosticsText.Text = T("Checking");
            return;
        }
        var lines = new StringBuilder();
        lines.AppendLine($"{T("Local")}  {T(result.Local.ToString())}");
        foreach (var item in new[] { result.Optimized, result.International })
        {
            lines.AppendLine().AppendLine(new Uri(item.Origin).Host);
            lines.AppendLine($"{T("Gateway")}  {T(item.Region.ToString())}");
            if (_edges.TryGetValue(item.Origin, out var edge))
                lines.AppendLine(ServerPlanCard.EdgeSummary(edge));
            lines.AppendLine($"{T("Samples")}  {item.Samples.Count}/3  -  {T("First")}  {TimeLabel(item.Samples.Count > 0 ? item.Samples[0] : null)}");
            string status = item.Available ? TimeLabel(item.Latency) : T((item.Failure ?? ServerFailure.Network).ToString());
            lines.AppendLine($"{T("Response")}  {status}");
            var ipv4 = Family(item.Origin, AddressFamily.InterNetwork, "IPv4");
            var ipv6 = Family(item.Origin, AddressFamily.InterNetworkV6, "IPv6");
            if (ipv4 != ServerRegion.Unknown && ipv6 != ServerRegion.Unknown && ipv4 != ipv6)
                lines.AppendLine(T("RegionMismatch"));
        }
        if (result.Split) lines.AppendLine(T("Split"));
        if (result.RoutedAbroad) lines.AppendLine(T("WarnProxyBody"));
        DiagnosticsText.Text = lines.ToString().TrimEnd();

        ServerRegion Family(string origin, AddressFamily family, string prefix)
        {
            lines.Append(prefix).Append("  ");
            if (!_details.TryGetValue((origin, family), out var check))
            {
                lines.AppendLine(T("CheckingShort"));
                return ServerRegion.Unknown;
            }
            lines.AppendLine(check.Failure.HasValue
                ? T(check.Failure.Value.ToString())
                : $"{T(check.Region.ToString())}  -  DNS {TimeLabel(check.Dns)}  -  TCP {TimeLabel(check.Tcp)}  -  TLS {TimeLabel(check.Tls)}");
            return check.Region;
        }
    }

    private void Copy_Click(object sender, RoutedEventArgs e) => Copy(CopyButton, DiagnosticsText.Text, "Copy");

    private void Rules_Click(object sender, RoutedEventArgs e) =>
        Copy(RulesButton, new Uri(OfficialServers.Optimized).Host, "Rules");

    private async void Copy(Button button, string text, string key)
    {
        try
        {
            var data = new DataPackage();
            data.SetText(text);
            Clipboard.SetContent(data);
            button.Content = T("Copied");
            await Task.Delay(1800, _lifetime.Token);
            if (!_closed) button.Content = T(key);
        }
        catch (Exception error) when (error is OperationCanceledException or System.Runtime.InteropServices.COMException) { }
    }
}
