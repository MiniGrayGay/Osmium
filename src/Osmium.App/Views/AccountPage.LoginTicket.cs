using Microsoft.UI.Xaml.Controls;
using Osmium.App.Services;
using Osmium.Core.Models;

namespace Osmium.App.Views;

public sealed partial class AccountPage
{
    private bool _pendingLoginTicketBusy;

    internal void TryHandlePendingLoginTicket()
    {
        if (!IsLoaded || XamlRoot == null || _pendingLoginTicketBusy) return;
        var pending = App.PeekPendingLoginTicket();
        if (pending == null) return;
        var acc = App.Engine.AccountService;
        if (acc.IsLoggedIn)
        {
            App.ClearPendingLoginTicket();
            return;
        }
        if (!acc.HasAgreementConsent)
        {
            ShowStatus(
                InfoBarSeverity.Informational,
                acc.FormatFriendlyError(OsmiumErrorCode.AgreementsRequired, 428));
            return;
        }
        _ = ProcessPendingLoginTicketAsync(pending.Value.Ticket, pending.Value.State);
    }

    private async Task ProcessPendingLoginTicketAsync(string ticket, string state)
    {
        if (_pendingLoginTicketBusy) return;
        _pendingLoginTicketBusy = true;
        SetBusy(true);
        var acc = App.Engine.AccountService;
        try
        {
            var result = await acc.LoginWithTicketAsync(ticket, state);
            if (!IsLoaded || XamlRoot == null) return;
            if (result.RequiresCaptcha && result.Challenge != null)
            {
                var verified = await CloudCaptchaWindow.ShowChallengeAsync<AccountLoginSessionData>(
                    acc, result.Challenge);
                if (verified == null)
                {
                    ShowStatus(InfoBarSeverity.Informational, LocalizationService.GetString("Conn_CaptchaCancelled"));
                    return;
                }
                result = verified;
                if (result.Ok && result.Data is { Stoken.Length: > 0, Ltoken.Length: > 0 } session)
                    acc.ApplyLoginSession(session.Email, session);
                if (!IsLoaded || XamlRoot == null) return;
            }

            if (result.RequiresTwoFa && result.TwoFaChallenge != null)
            {
                App.ClearPendingLoginTicket();
                await ShowTwoFaVerifyDialogAsync(string.Empty, result.TwoFaChallenge.TwoFaToken);
                return;
            }

            if (result.Ok && acc.IsLoggedIn)
            {
                App.ClearPendingLoginTicket();
                _wizardStep = -1;
                ShowStatus(InfoBarSeverity.Success, LocalizationService.GetString("Acc_MsgLoginSuccess"));
                RefreshViewState();
                _ = RefreshAllAccountDataAsync();
                _ = App.Engine.SyncSignalingStatusAsync();
                return;
            }

            if (result.Code == OsmiumErrorCode.AgreementsRequired || result.HttpStatusCode == 428)
            {
                // Keep the ticket queued so accepting the refreshed manifest
                // can immediately continue the deep-link sign-in.
                ShowStatus(
                    InfoBarSeverity.Informational,
                    acc.FormatFriendlyError(result.Code, result.HttpStatusCode));
                _ = LoadAgreementsAsync(changed: true);
                return;
            }

            var terminal = result.HttpStatusCode is 400 or 401 or 403 or 410 ||
                           result.Code is OsmiumErrorCode.TicketExpired or OsmiumErrorCode.Forbidden
                               or OsmiumErrorCode.InvalidInput;
            if (terminal) App.ClearPendingLoginTicket();
            ShowStatus(
                InfoBarSeverity.Error,
                acc.FormatFriendlyError(result.Code, result.HttpStatusCode, result.RetryAfter));
        }
        catch
        {
            if (IsLoaded) ShowStatus(InfoBarSeverity.Error, LocalizationService.GetString("Acc_ErrGeneric"));
        }
        finally
        {
            _pendingLoginTicketBusy = false;
            if (IsLoaded) SetBusy(false);
        }
    }
}
