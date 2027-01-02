using Microsoft.UI.Xaml;
using Osmium.App.Services;
using Osmium.Plugins;
using Osmium.PluginSdk;

namespace Osmium.App.Views;

internal static class PluginInstallation
{
    private static readonly SemaphoreSlim Gate = new(1);

    public static string Summary(Package package, bool replace)
    {
        var m = package.Manifest;
        var text = PluginUi.L("Unsigned") + (replace ? "\n\n" + PluginUi.L("Replace") : "") +
            $"\n\n{m.Label(LocalizationService.ActiveLanguage, m.Name)}   {m.Version}\n{m.Author}\nSHA-256   {package.Digest}";
        if (m.Permissions.Length != 0) text += "\n\n" + PluginUi.L("Access") + "\n" +
            string.Join("\n", m.Permissions.Select(key => PluginUi.L(key.Replace('.', '_'))));
        foreach (var endpoint in m.Endpoints) text += $"\n{endpoint.Method}   {endpoint.Url}";
        if (m.Permissions.Contains(Capability.Export)) text += "\n\n" + PluginUi.L("Share");
        return text;
    }

    public static async Task<string> Request(FrameworkElement owner, PluginManager manager, string id, string? expectedHash,
        Func<bool> valid, CancellationToken token = default)
    {
        bool Current() => !token.IsCancellationRequested && owner.IsLoaded && !MainWindow.PluginsLocked &&
            App.MainWindowInstance?.Plugins == manager && !manager.SafeMode && valid();
        if (!Current() || !PluginCatalog.IsId(id) || !Gate.Wait(0)) return "Failed";
        try
        {
            var service = new PluginCatalog();
            var old = manager.Installed.FirstOrDefault(p => p.Identity.Id == id);
            var item = await service.GetAsync(id, token);
            if (item == null) return "NotListed";
            if (expectedHash != null && expectedHash != item.Identity.Sha256) return "Changed";
            if (old != null && Version.Parse(item.Identity.Version) <= Version.Parse(old.Identity.Version)) return "Latest";
            if (!Current()) return "Failed";
            var package = await service.FetchAsync(item, token);
            if (!Current()) return "Failed";
            var action = old == null ? LocalizationService.GetString("Dialog_DriverActionInstall") : PluginUi.L("Update");
            if (!await PluginUi.Confirm(owner, package.Manifest, Summary(package, old != null), action)) return "Cancelled";
            if (!Current() || (await service.GetAsync(id, token))?.Identity != item.Identity || !Current()) return "Changed";
            manager.InstallChecked(package, old);
            return "Installed";
        }
        catch (Exception error)
        {
            App.Engine.Logging.Warn($"Plugin catalog request failed: {error.GetType().Name}");
            return "Failed";
        }
        finally { Gate.Release(); }
    }
}
