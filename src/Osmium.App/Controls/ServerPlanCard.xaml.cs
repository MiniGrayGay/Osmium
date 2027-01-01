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

    private void Select_Click(object sender, RoutedEventArgs e) => _select?.Invoke(_origin);
}
