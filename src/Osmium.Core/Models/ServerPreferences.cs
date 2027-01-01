namespace Osmium.Core.Models;

public sealed class ServerPreferences
{
    public bool AllowRemoteControl { get; init; }
    public bool RequireApprovalDialog { get; init; } = true;
    public bool HostAllowInputControl { get; init; }
    public bool HostAllowFileTransfer { get; init; }
    public bool HostAllowRemotePower { get; init; }
    public bool HostAllowQuickLaunch { get; init; }
    public bool HostAllowRemoteDriverMgmt { get; init; }
    public bool HostAllowPrivacyScreen { get; init; }
    public bool StandaloneFileTransferEnabled { get; init; }
    public bool StandaloneFileTransferExplicitlyEnabled { get; init; }
    public bool AllowSessionClipboard { get; init; }
    public bool EnableSharedClipboard { get; init; }
    public bool EnableFileTransfer { get; init; }
    public List<RecentSessionRecord> RecentSessions { get; init; } = [];
    public Dictionary<string, RemoteSessionProfile> RemoteSessionProfiles { get; init; } = new();
    public Dictionary<string, RemoteSessionWindowSize> RemoteSessionWindowSizes { get; init; } = new();
    public Dictionary<string, RemoteOsdLayout> RemoteSessionOsdLayouts { get; init; } = new();

    public static ServerPreferences From(OsmiumSettings settings) => new()
    {
        AllowRemoteControl = settings.AllowRemoteControl,
        RequireApprovalDialog = settings.RequireApprovalDialog,
        HostAllowInputControl = settings.HostAllowInputControl,
        HostAllowFileTransfer = settings.HostAllowFileTransfer,
        HostAllowRemotePower = settings.HostAllowRemotePower,
        HostAllowQuickLaunch = settings.HostAllowQuickLaunch,
        HostAllowRemoteDriverMgmt = settings.HostAllowRemoteDriverMgmt,
        HostAllowPrivacyScreen = settings.HostAllowPrivacyScreen,
        StandaloneFileTransferEnabled = settings.StandaloneFileTransferEnabled,
        StandaloneFileTransferExplicitlyEnabled = settings.StandaloneFileTransferExplicitlyEnabled,
        AllowSessionClipboard = settings.AllowSessionClipboard,
        EnableSharedClipboard = settings.EnableSharedClipboard,
        EnableFileTransfer = settings.EnableFileTransfer,
        RecentSessions = settings.RecentSessions,
        RemoteSessionProfiles = settings.RemoteSessionProfiles,
        RemoteSessionWindowSizes = settings.RemoteSessionWindowSizes,
        RemoteSessionOsdLayouts = settings.RemoteSessionOsdLayouts
    };

    public void Apply(OsmiumSettings settings)
    {
        settings.AllowRemoteControl = AllowRemoteControl;
        settings.RequireApprovalDialog = RequireApprovalDialog;
        settings.HostAllowInputControl = HostAllowInputControl;
        settings.HostAllowFileTransfer = HostAllowFileTransfer;
        settings.HostAllowRemotePower = HostAllowRemotePower;
        settings.HostAllowQuickLaunch = HostAllowQuickLaunch;
        settings.HostAllowRemoteDriverMgmt = HostAllowRemoteDriverMgmt;
        settings.HostAllowPrivacyScreen = HostAllowPrivacyScreen;
        settings.StandaloneFileTransferEnabled = StandaloneFileTransferEnabled;
        settings.StandaloneFileTransferExplicitlyEnabled = StandaloneFileTransferExplicitlyEnabled;
        settings.AllowSessionClipboard = AllowSessionClipboard;
        settings.EnableSharedClipboard = EnableSharedClipboard;
        settings.EnableFileTransfer = EnableFileTransfer;
        settings.RecentSessions = RecentSessions;
        settings.RemoteSessionProfiles = RemoteSessionProfiles;
        settings.RemoteSessionWindowSizes = RemoteSessionWindowSizes;
        settings.RemoteSessionOsdLayouts = RemoteSessionOsdLayouts;
    }
}
