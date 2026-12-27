using Osmium.App.Services;
using Osmium.Core.Network;

namespace Osmium.App;

public partial class App
{
    private void QueueRemoteUpdate(RemoteUpdateRequest request)
    {
        var window = MainWindowInstance;
        if (window == null || !window.DispatcherQueue.TryEnqueue(() => _ = RunRemoteUpdateAsync(window, request)))
        {
            _ = request.RespondAsync(RemoteUpdateStatus.Unavailable);
        }
    }

    private async Task RunRemoteUpdateAsync(MainWindow window, RemoteUpdateRequest request)
    {
        var account = Engine.AccountService;
        bool accepted = false;
        RemoteUpdateStatus? GetBlockedStatus(bool handoff = false)
        {
            if (!(accepted ? request.IsSessionCurrent() : request.IsCurrent()) ||
                _updateLifetime.IsCancellationRequested || !account.IsLoggedIn ||
                account.IsLocked || account.CurrentUserId != request.UserId) return RemoteUpdateStatus.Unavailable;
            return GetUpdateBlocker(handoff);
        }

        if (_updateInProgress)
        {
            await request.RespondAsync(RemoteUpdateStatus.Busy);
            return;
        }

        _updateInProgress = true;
        var status = RemoteUpdateStatus.Failed;
        try
        {
            if (GetBlockedStatus() is { } blocked) status = blocked;
            else
            {
                using var deadline = CancellationTokenSource.CreateLinkedTokenSource(_updateLifetime.Token);
                deadline.CancelAfter(TimeSpan.FromSeconds(8));
                var result = await StartupWindowsUpdate.GetOfferAsync(account.GetServiceBaseUri(),
                    LocalizationService.ActiveLanguage, deadline.Token);
                if (GetBlockedStatus() is { } changed) status = changed;
                else if (result.Plan == null)
                    status = result.Manual == null ? RemoteUpdateStatus.Current : RemoteUpdateStatus.Unavailable;
                else
                {
                    if (result.Plan.Installer != null)
                    {
                        deadline.Token.ThrowIfCancellationRequested();
                        await request.RespondAsync(RemoteUpdateStatus.Started);
                        accepted = true;
                    }
                    status = await StartupWindowsUpdate.HandoffAsync(result.Plan, Program.LaunchedAtStartup,
                        GetBlockedStatus, null, accepted ? _updateLifetime.Token : deadline.Token);
                }
            }
        }
        catch (NotSupportedException)
        {
            status = RemoteUpdateStatus.Unavailable;
        }
        catch (Exception ex)
        {
            Engine.Logging.Warn($"Remote Windows update could not start ({ex.GetType().Name}).");
        }

        try
        {
            if (!accepted) await request.RespondAsync(status);
        }
        finally
        {
            if (status == RemoteUpdateStatus.Started) window.ForceExit();
            else
            {
                Engine.Coordinator.CancelUpdateHandoff();
                _updateInProgress = false;
            }
        }
    }
}
