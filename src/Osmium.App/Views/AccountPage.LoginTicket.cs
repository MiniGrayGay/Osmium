using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Osmium.App.Services;
using Osmium.Core.Models;

namespace Osmium.App.Views;

public sealed partial class AccountPage
{
    private bool _pendingLoginTicketBusy;
    private (string Ticket, string State, Uri Server)? _confirmedLoginTicket;

    internal void TryHandlePendingLoginTicket()
    {
        if (!IsLoaded || XamlRoot == null || _pendingLoginTicketBusy) return;
        var pending = App.PeekPendingLoginTicket();
        if (pending == null) return;
        var acc = App.Engine.AccountService;
        if (acc.IsLoggedIn)
        {
            App.ClearPendingLoginTicket(pending.Value.State);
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
            var server = acc.GetServiceBaseUri();
            var generation = acc.LoginGeneration;
            if (_confirmedLoginTicket != (ticket, state, server))
            {
                var confirm = new ContentDialog
                {
                    XamlRoot = XamlRoot,
                    RequestedTheme = ActualTheme,
                    Title = LocalizationService.GetString("Acc_LoginTicketConfirmTitle"),
                    Content = new TextBlock
                    {
                        Text = LocalizationService.Format(
                            "Acc_LoginTicketConfirmBodyFmt", acc.GetServiceBaseUri().ToString()),
                        TextWrapping = TextWrapping.Wrap
                    },
                    PrimaryButtonText = LocalizationService.GetString("Acc_LoginTicketConfirmBtn"),
                    CloseButtonText = LocalizationService.GetString("Dialog_Cancel"),
                    DefaultButton = ContentDialogButton.Close
                };
                var decision = await confirm.ShowAsync();
                if (!IsLoaded || XamlRoot == null) return;
                if (decision != ContentDialogResult.Primary)
                {
                    App.ClearPendingLoginTicket(state);
                    return;
                }
                _confirmedLoginTicket = (ticket, state, server);
            }
            if (App.PeekPendingLoginTicket() != (ticket, state) || server != acc.GetServiceBaseUri() ||
                generation != acc.LoginGeneration || acc.IsLoggedIn) return;
            var result = await acc.LoginWithTicketAsync(ticket, state);
            if (!IsLoaded || XamlRoot == null) return;
            if (result.RequiresCaptcha && result.Challenge != null)
            {
                var verified = await CloudCaptchaWindow.ShowChallengeAsync<AccountLoginSessionData>(
                    acc, result.Challenge);
                if (App.PeekPendingLoginTicket() != (ticket, state) || server != acc.GetServiceBaseUri() ||
                    generation != acc.LoginGeneration || acc.IsLoggedIn) return;
                if (verified == null)
                {
                    ShowStatus(InfoBarSeverity.Informational, LocalizationService.GetString("Conn_CaptchaCancelled"));
                    return;
                }
                result = acc.CompleteTicketLogin(verified, generation, server);
                if (!IsLoaded || XamlRoot == null) return;
            }

            if (result.RequiresTwoFa && result.TwoFaChallenge != null)
            {
                App.ClearPendingLoginTicket(state);
                await ShowTwoFaVerifyDialogAsync(string.Empty, result.TwoFaChallenge.TwoFaToken);
                return;
            }

            if (result.Ok && acc.IsLoggedIn)
            {
                App.ClearPendingLoginTicket(state);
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
            if (terminal) App.ClearPendingLoginTicket(state);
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
            if (App.PeekPendingLoginTicket() is { } next && next.State != state)
                DispatcherQueue.TryEnqueue(TryHandlePendingLoginTicket);
        }
    }
}
