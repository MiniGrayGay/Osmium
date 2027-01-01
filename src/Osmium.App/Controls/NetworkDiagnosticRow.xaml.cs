using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Automation;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Osmium.App.Services;
using Osmium.Core.Network;
using Windows.UI;

namespace Osmium.App.Controls;

public sealed partial class NetworkDiagnosticRow : UserControl
{
    public NetworkTestReport? Report { get; private set; }
    public bool Expanded => Details.Visibility == Visibility.Visible;
    public event Action? Toggled;

    private static string T(string key) => LocalizationService.GetString("NetworkTest_" + key);

    public NetworkDiagnosticRow()
    {
        InitializeComponent();
        ActualThemeChanged += (_, _) => UpdateColor();
        Loaded += (_, _) => UpdateColor();
    }

    public void Configure(string title, bool divider, string? subtitle = null)
    {
        Caption.Text = title;
        Divider.Visibility = divider ? Visibility.Visible : Visibility.Collapsed;
        SetSubtitle(subtitle);
        ShowReport(null);
        SetExpanded(Expanded);
    }

    public void SetSubtitle(string? text)
    {
        Place.Text = text ?? "";
        Place.Visibility = string.IsNullOrEmpty(text) ? Visibility.Collapsed : Visibility.Visible;
    }

    public void ShowReport(NetworkTestReport? report)
    {
        if (report?.Edge != null || Report?.Edge != null)
            SetSubtitle(report?.Edge is { } edge ? ServerPlanCard.EdgeSummary(edge) : null);
        Report = report;
        bool running = report == null || report.Verdict == NetworkVerdict.Running;
        Busy.IsActive = running;
        Busy.Visibility = running ? Visibility.Visible : Visibility.Collapsed;
        Mark.Visibility = running ? Visibility.Collapsed : Visibility.Visible;
        Mark.Glyph = report?.Verdict switch
        {
            NetworkVerdict.Passed => "\uE73E",
            NetworkVerdict.Partial => "\uE7BA",
            NetworkVerdict.Failed => "\uEA39",
            _ => "\uE738"
        };
        ValueText.Text = report?.Label switch
        {
            null => T("Running"),
            "Latency" when report.Edge != null => $"{LocalizationService.GetString("ServerPlan_Response")}  {report.Value} {T("Latency")}",
            "Latency" or "Dbm" => $"{report.Value} {T(report.Label)}",
            "Bars" or "Reachable" => $"{report.Value}/{report.Total ?? 5} {T(report.Label)}",
            _ => T(report.Label)
        };
        Transcript.Text = report?.Log ?? T("TestingLog");
        AutomationProperties.SetName(Toggle, string.Join(" - ",
            new[] { Caption.Text, Place.Text, ValueText.Text }.Where(s => !string.IsNullOrEmpty(s))));
        UpdateColor();
    }

    private void UpdateColor()
    {
        bool dark = ActualTheme == ElementTheme.Dark;
        static Color Rgb(byte r, byte g, byte b) => Color.FromArgb(255, r, g, b);
        var color = (Report?.Verdict, dark) switch
        {
            (NetworkVerdict.Passed, true) => Rgb(96, 217, 142),
            (NetworkVerdict.Passed, false) => Rgb(18, 129, 64),
            (NetworkVerdict.Partial, true) => Rgb(255, 203, 101),
            (NetworkVerdict.Partial, false) => Rgb(152, 96, 0),
            (NetworkVerdict.Failed, true) => Rgb(255, 146, 141),
            (NetworkVerdict.Failed, false) => Rgb(184, 41, 49),
            (_, true) => Rgb(190, 193, 203),
            _ => Rgb(98, 103, 113)
        };
        Mark.Foreground = ValueText.Foreground = new SolidColorBrush(color);
    }

    public void SetExpanded(bool value)
    {
        Details.Visibility = value ? Visibility.Visible : Visibility.Collapsed;
        Chevron.Glyph = value ? "\uE70E" : "\uE70D";
        AutomationProperties.SetHelpText(Toggle, T(value ? "Collapse" : "Expand"));
    }

    private void Toggle_Click(object sender, RoutedEventArgs e)
    {
        SetExpanded(!Expanded);
        Toggled?.Invoke();
    }

    private void Header_SizeChanged(object sender, SizeChangedEventArgs e)
    {
        bool compact = e.NewSize.Width < 345;
        Grid.SetColumnSpan(Labels, compact ? 3 : 1);
        Grid.SetRow(ValueText, compact ? 1 : 0);
        Grid.SetRow(Indicator, compact ? 1 : 0);
        Grid.SetColumn(ValueText, compact ? 0 : 1);
        Grid.SetColumnSpan(ValueText, compact ? 2 : 1);
        ValueText.MaxWidth = compact ? Math.Max(80, e.NewSize.Width - 52) : 160;
        Grid.SetRowSpan(Chevron, compact ? 2 : 1);
    }
}
