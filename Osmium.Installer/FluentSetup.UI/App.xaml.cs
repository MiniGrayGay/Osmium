using Microsoft.UI.Xaml;
using Osmium.App.Services;
using System.Text;

namespace FluentSetupUI;

public partial class App : Application
{
    private MainWindow? _window;

    public App()
    {
        InitializeComponent();
    }

    protected override void OnLaunched(LaunchActivatedEventArgs args)
    {
        string[] input = Environment.GetCommandLineArgs();
        if (input.Length != 8 || !Version.TryParse(input[2], out _) ||
            input[5] is not ("install" or "uninstall") ||
            !input[6].StartsWith("OsmiumSetup-", StringComparison.Ordinal) ||
            !uint.TryParse(input[7], out var parentPid) || parentPid == 0 ||
            input[3].Length != 4 || input[3].Any(c => c is not ('0' or '1')))
        {
            Exit();
            return;
        }

        LocalizationService.Initialize(input[1] is "chs" or "en" ? "auto" : input[1]);
        _window = new MainWindow(input[2], input[3], Encoding.Unicode.GetString(Convert.FromHexString(input[4])),
            input[5] == "uninstall", input[6], parentPid);
        _window.Activate();
    }
}
