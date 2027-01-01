using System.Security.Cryptography;
using Osmium.Core.Models;
using Osmium.Core.Network;

namespace Osmium.Core.Services;

public sealed partial class SettingsService
{
    private string IdentityPath(string domain) => _identityPath + ServerTrust.Suffix(domain);

    private DeviceIdentity? LoadIdentity(string domain)
    {
        var saved = TryLoadEncryptedIdentity(IdentityPath(domain), _isServiceHostMode);
        if (saved == null && domain == OfficialServers.Optimized && File.Exists(_legacyIdentityPath))
            saved = TryLoadLegacyPlaintextIdentity(_legacyIdentityPath);
        if (saved != null && saved.Domain != domain &&
            !(string.IsNullOrEmpty(saved.Domain) && domain == OfficialServers.Optimized))
            throw new InvalidDataException();
        return saved;
    }

    private static void PrepareIdentity(DeviceIdentity identity, string domain)
    {
        identity.Domain = domain;
        if (string.IsNullOrWhiteSpace(identity.SigningSeed)) identity.SigningSeed = ServerTrust.NewSeed();
        if (string.IsNullOrWhiteSpace(identity.InstanceId))
            identity.InstanceId = DeviceIdentity.GenerateDeviceSecret()[..24];
        identity.EnsureValid();
    }

    public string? KnownServerKey(string address)
    {
        lock (_lock)
        {
            var domain = ServerTrust.Domain(address);
            var saved = LoadIdentity(domain);
            if (saved == null && File.Exists(IdentityPath(domain))) throw new CryptographicException();
            return saved?.ServerKey;
        }
    }

    public void SelectServer(string address, string? verifiedKey)
    {
        lock (_lock)
        {
            var target = ServerTrust.Domain(address);
            var previous = Identity;
            string lastAddress = Settings.SignalingServerOverride;
            bool pending = Settings.ServerSelectionPending;
            var prefs = ServerPreferences.From(Settings);
            var next = previous.Domain == target ? previous : LoadIdentity(target);
            if (next == null && File.Exists(IdentityPath(target))) throw new CryptographicException();
            next ??= new DeviceIdentity { DeviceName = OfficialServers.IsOfficial(target) ? Environment.MachineName : "Osmium PC" };
            if (!OfficialServers.IsOfficial(target))
            {
                if (string.IsNullOrWhiteSpace(verifiedKey) || !string.IsNullOrEmpty(next.ServerKey) && next.ServerKey != verifiedKey)
                    throw new CryptographicException();
                next.ServerKey = verifiedKey;
            }
            PrepareIdentity(next, target);
            try
            {
                if (target != previous.Domain)
                {
                    Settings.ServerProfiles[previous.Domain] = prefs;
                    (Settings.ServerProfiles.GetValueOrDefault(target) ??
                        (OfficialServers.IsOfficial(target) ? ServerPreferences.From(new OsmiumSettings()) : new ServerPreferences())).Apply(Settings);
                }
                Identity = next;
                Settings.SignalingServerOverride = address == OfficialServers.Optimized ? string.Empty : address;
                Settings.ServerSelectionPending = false;
                Settings.ProfileDomain = target;
                if (!SaveIdentityCore()) throw new CryptographicException();
                SaveSettings();
            }
            catch
            {
                Identity = previous;
                Settings.SignalingServerOverride = lastAddress;
                Settings.ServerSelectionPending = pending;
                Settings.ProfileDomain = previous.Domain;
                prefs.Apply(Settings);
                throw;
            }
        }
        DeviceIdChanged?.Invoke(Identity.DeviceId);
    }
}
