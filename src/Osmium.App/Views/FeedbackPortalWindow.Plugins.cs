using System.Text.Json;
using System.Text.RegularExpressions;
using Microsoft.Web.WebView2.Core;
using Osmium.Plugins;
using Osmium.App.Services;

namespace Osmium.App.Views;

public sealed partial class FeedbackPortalWindow
{
    private static bool StorePage(string url) => Uri.TryCreate(url, UriKind.Absolute, out var uri) &&
        uri.GetLeftPart(UriPartial.Path) == PluginCatalog.Origin + "/plugins" &&
        uri.UserInfo.Length == 0 && uri.Query.Length == 0;

    private static bool IsStoreLink(string url) => Package.ValidLink(url, true) || Package.ValidLink(url, false) ||
        Regex.IsMatch(url, @"\Ahttps://github\.com/OsmiumRemote/OsmiumPlugins/(?:pull/[1-9][0-9]*|actions/runs/[1-9][0-9]*|tree/[0-9a-f]{40}/plugins/[a-z0-9.-]{1,80})\z");

    internal static async Task OpenStoreLink(string url)
    {
        try
        {
            if (IsStoreLink(url) && !MainWindow.PluginsLocked) await Windows.System.Launcher.LaunchUriAsync(new Uri(url));
        }
        catch (Exception e) { App.Engine.Logging.Warn($"Plugin link: {e.GetType().Name}"); }
    }

    private async void StoreMessage(CoreWebView2 sender, CoreWebView2WebMessageReceivedEventArgs args)
    {
        try
        {
            string source = args.Source;
            if (!_store || !IsCurrent || sender.Source != source || !StorePage(source) ||
                App.MainWindowInstance?.Plugins is not { } manager || MainWindow.PluginsLocked || manager.SafeMode) return;
            var message = args.TryGetWebMessageAsString();
            if (message is not { Length: > 0 and <= 180 }) return;
            var parts = message.Split(':');
            if (parts.Length < 2 || !PluginCatalog.IsId(parts[1])) return;
            string id = parts[1];
            bool Valid() => IsCurrent && sender.Source == source && App.MainWindowInstance?.Plugins == manager && !MainWindow.PluginsLocked;
            string? status = null;
            if (parts is ["install", _, { Length: 64 } hash] && hash.All(char.IsAsciiHexDigit))
            {
                status = await PluginInstallation.Request(RootGrid, manager, id, hash, Valid, _storeLifetime.Token);
            }
            else if (parts is not ["query", _]) return;
            if (!Valid()) return;
            var plugin = manager.Installed.FirstOrDefault(p => p.Identity.Id == id);
            sender.PostWebMessageAsJson(JsonSerializer.Serialize(new
            {
                kind = "plugin", id, version = plugin?.Identity.Version, status,
                message = status == null ? null : LocalizationService.GetString("Plugin_" + status)
            }));
        }
        catch (Exception error) { App.Engine.Logging.Warn($"Plugin message failed: {error.GetType().Name}"); }
    }
}
