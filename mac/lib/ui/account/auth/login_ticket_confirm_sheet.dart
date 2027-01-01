import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_ui/macos_ui.dart';
import 'package:osmium_legal/osmium_legal.dart';
import 'package:osmium_network/account_session.dart';
import 'package:osmium_network/agreement_webview.dart';
import 'package:osmium_network/login_email.dart';

import '../../../core/constants/osmium_constants.dart';
import '../../../core/models/account_models.dart';
import '../../../core/strings.dart';
import '../../../services/account/account_service.dart';
import '../../../state/app_controller.dart';
import '../../session/captcha_webview_page.dart';
import '../../theme/osmium_mac_theme.dart';
import '../../theme/osmium_typography.dart';
import '../../widgets/osmium_card.dart';
import '../../widgets/osmium_dialogs.dart';

enum _LoginTicketStage { confirm, loading, agreement, twoFa, error }

/// Exchanges an `osmium://login` ticket and keeps the agreement, CAPTCHA, and
/// two-factor continuation in one modal flow so background deep links cannot
/// stall or sign in without visible feedback.
class LoginTicketConfirmSheet extends ConsumerStatefulWidget {
  const LoginTicketConfirmSheet({super.key, required this.ticket});

  final LoginTicket ticket;

  @override
  ConsumerState<LoginTicketConfirmSheet> createState() =>
      _LoginTicketConfirmSheetState();
}

class _LoginTicketConfirmSheetState
    extends ConsumerState<LoginTicketConfirmSheet> {
  static final _codePattern = RegExp(r'^\d{6}$');

  final _code = TextEditingController();
  late final AccountService _account = ref.read(accountServiceProvider);
  late final LoginEmail _emailFactor = LoginEmail(() {
    if (mounted) setState(() {});
  });
  _LoginTicketStage _stage = _LoginTicketStage.loading;
  String? _twoFaToken;
  String? _error;
  bool _busy = true;
  bool _started = false;
  bool _retryable = true;
  bool _confirmed = false;
  late final String _initialServer;

  @override
  void initState() {
    super.initState();
    _initialServer = _account.apiBaseUrl;
    _account.agreements.addListener(_onAgreementsChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_bootstrap());
    });
  }

  @override
  void dispose() {
    _account.agreements.removeListener(_onAgreementsChanged);
    _emailFactor.reset();
    _code.dispose();
    super.dispose();
  }

  void _onAgreementsChanged() {
    if (!mounted) return;
    if (_stage == _LoginTicketStage.agreement &&
        _account.agreements.accepted &&
        !_started) {
      setState(() {
        _stage = _LoginTicketStage.confirm;
        _busy = false;
      });
      return;
    }
    setState(() {});
  }

  Future<void> _bootstrap() async {
    if (!mounted) return;
    if (ref.read(appControllerProvider).isLoggedIn) {
      // Never silently replace an active account from a background deep link.
      await _completeConsumed();
      if (mounted) Navigator.of(context).pop(false);
      return;
    }
    if (!_account.agreements.ready) {
      try {
        await _account.agreements.load();
      } catch (_) {
      }
    }
    if (!mounted) return;
    if (!_account.agreements.accepted) {
      setState(() {
        _stage = _LoginTicketStage.agreement;
        _busy = false;
      });
      return;
    }
    setState(() {
      _stage = _LoginTicketStage.confirm;
      _busy = false;
    });
  }

  void _confirmExchange() {
    _confirmed = true;
    unawaited(_exchange());
  }

  Future<void> _exchange() async {
    if (!mounted || _started || !_confirmed) return;
    if (_initialServer != _account.apiBaseUrl || _account.isLoggedIn) {
      Navigator.of(context).pop(false);
      return;
    }
    _started = true;
    setState(() {
      _stage = _LoginTicketStage.loading;
      _busy = true;
      _error = null;
    });
    try {
      final app = ref.read(appControllerProvider);
      final result = await _account.processLoginTicket(
        ticket: widget.ticket,
        identity: app.identity,
      );
      if (!mounted) return;
      await _handleResult(result);
    } catch (_) {
      if (mounted) {
        setState(() {
          _stage = _LoginTicketStage.error;
          _retryable = true;
          _error = appStrings.actionFailedTryAgain;
        });
      }
    } finally {
      _started = false;
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _handleResult(AccountApiResult<AccountSessionData> result) async {
    if (!mounted) return;
    if (result.ok && _account.isLoggedIn) {
      await _completeConsumed();
      if (mounted) Navigator.of(context).pop(true);
      return;
    }
    if (result.message == 'agreements_required') {
      setState(() {
        _stage = _LoginTicketStage.agreement;
        _retryable = true;
        _error = null;
      });
      unawaited(_account.agreements.load(changed: true));
      return;
    }
    if (result.needsCaptcha && result.challenge != null) {
      final verified = await _solveCaptcha(result.challenge!);
      if (!mounted) return;
      if (verified == null) {
        _fail(appStrings.signInFailed);
        return;
      }
      if (_account.isLoggedIn) {
        await _completeConsumed();
        if (mounted) Navigator.of(context).pop(true);
        return;
      }
      final token = (verified['two_fa_token'] ?? '').toString().trim();
      if (token.isNotEmpty) {
        _enterTwoFa(token);
        return;
      }
      _fail(appStrings.signInFailed);
      return;
    }
    if (result.requiresTwoFa && result.twoFaToken.trim().isNotEmpty) {
      _enterTwoFa(result.twoFaToken.trim());
      return;
    }
    if (result.isPending) {
      setState(() {
        _stage = _LoginTicketStage.error;
        _retryable = true;
        _error = _failure(result);
      });
      return;
    }
    final normalized = result.message.toUpperCase();
    final terminal = result.message == 'unsupported_ticket_exchange' ||
        result.message == 'invalid_login_ticket' ||
        result.message == 'login_ticket_expired_or_consumed' ||
        result.code == OsmiumErrorCode.ticketExpired ||
        result.httpStatusCode == 401 ||
        result.httpStatusCode == 403 ||
        result.httpStatusCode == 410 ||
        normalized.contains('TICKET_EXPIRED') ||
        normalized.contains('TICKET_REPLAY');
    setState(() {
      _stage = _LoginTicketStage.error;
      _retryable = !terminal;
      _error = _failure(result);
    });
  }

  String _failure(AccountApiResult<dynamic> result) =>
      result.httpStatusCode == 0
      ? appStrings.accountServiceUnavailable
      : result.message.isEmpty
      ? appStrings.actionFailedTryAgain
      : result.message;

  void _fail(String message) {
    if (!mounted) return;
    setState(() {
      _stage = _LoginTicketStage.error;
      _retryable = true;
      _error = message;
    });
  }

  Future<Map<String, dynamic>?> _solveCaptcha(
    AccountChallengeInfo challenge,
  ) => Navigator.of(context).push<Map<String, dynamic>>(
    CupertinoPageRoute(
      builder: (_) => CaptchaWebViewPage(
        challenge: challenge,
        accountService: _account,
      ),
    ),
  );

  Future<void> _completeConsumed() async {
    await ref
        .read(secureStorageProvider)
        .completeLoginTicket(widget.ticket, consumed: true);
  }

  void _enterTwoFa(String token) {
    _emailFactor.reset();
    _code.clear();
    setState(() {
      _twoFaToken = token;
      _stage = _LoginTicketStage.twoFa;
      _error = null;
      _retryable = true;
    });
  }

  Future<void> _sendFactorEmail() async {
    final token = _twoFaToken;
    if (token == null || _busy || _emailFactor.seconds != 0) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final data = await _account.sendFactorEmail(
        token,
        _solveCaptcha,
        () => mounted && token == _twoFaToken,
      );
      if (!mounted || data == null) return;
      _emailFactor.sent(data, appStrings.factorFailed);
      _code.clear();
    } on FormatException catch (error) {
      if (mounted) setState(() => _error = error.message);
    } catch (_) {
      if (mounted) setState(() => _error = appStrings.factorFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _verifyTwoFa() async {
    final token = _twoFaToken;
    if (token == null || _busy) return;
    final email = _emailFactor.selected;
    final code = _code.text.trim();
    if (!_codePattern.hasMatch(code)) {
      setState(() {
        _error = email
            ? appStrings.enterThe6DigitEmailCode
            : appStrings.pleaseEnterThe6DigitAuthenticatorCode;
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final result = await _account.verifyTwoFaLogin(
        twoFaToken: token,
        code: code,
        email: email,
      );
      if (!mounted) return;
      if (result.needsCaptcha && result.challenge != null) {
        final verified = await _solveCaptcha(result.challenge!);
        if (!mounted) return;
        if (verified == null) {
          _fail(appStrings.signInFailed);
          return;
        }
        if (_account.isLoggedIn) {
          await _completeConsumed();
          if (mounted) Navigator.of(context).pop(true);
          return;
        }
        final nextToken = (verified['two_fa_token'] ?? '').toString().trim();
        if (nextToken.isNotEmpty) {
          _enterTwoFa(nextToken);
          return;
        }
        _fail(appStrings.signInFailed);
        return;
      }
      if (result.ok && _account.isLoggedIn) {
        await _completeConsumed();
        if (mounted) Navigator.of(context).pop(true);
        return;
      }
      if (result.code == OsmiumErrorCode.twoFaExpired) {
        _fail(_failure(result));
        return;
      }
      if (email && result.code == OsmiumErrorCode.twoFaInvalid) {
        setState(() => _error = appStrings.factorEmailWrong);
        return;
      }
      setState(() => _error = _failure(result));
    } catch (_) {
      if (mounted) setState(() => _error = appStrings.actionFailedTryAgain);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _retry() {
    if (!_account.agreements.accepted) {
      setState(() {
        _error = null;
        _stage = _LoginTicketStage.agreement;
        _busy = false;
      });
      unawaited(_account.agreements.load(changed: true));
      return;
    }
    setState(() {
      _error = null;
      _stage = _LoginTicketStage.loading;
      _busy = true;
    });
    if (_confirmed) {
      unawaited(_exchange());
    } else {
      _confirmExchange();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return OsmiumSheet(
      title: appStrings.signInLabel,
      width: 620,
      actions: [
        OsmiumButton(
          controlSize: ControlSize.large,
          secondary: true,
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: OsmiumText(l.actionCancel),
        ),
        if (_stage == _LoginTicketStage.confirm)
          OsmiumButton(
            controlSize: ControlSize.large,
            onPressed: _busy ? null : _confirmExchange,
            child: OsmiumText(l.actionConfirm),
          ),
        if (_stage == _LoginTicketStage.twoFa)
          OsmiumButton(
            controlSize: ControlSize.large,
            onPressed: _busy ? null : _verifyTwoFa,
            child: OsmiumText(l.verifySignIn),
          ),
        if (_stage == _LoginTicketStage.error && _retryable)
          OsmiumButton(
            controlSize: ControlSize.large,
            onPressed: _busy ? null : _retry,
            child: OsmiumText(l.actionRetry),
          ),
      ],
      child: switch (_stage) {
        _LoginTicketStage.confirm => _confirmBody(context),
        _LoginTicketStage.loading => const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: CupertinoActivityIndicator(),
          ),
        ),
        _LoginTicketStage.agreement => _agreementBody(),
        _LoginTicketStage.twoFa => _twoFaBody(context),
        _LoginTicketStage.error => _errorBody(context),
      },
    );
  }

  Widget _confirmBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        OsmiumText(context.l10n.loginLinkConfirm),
        OsmiumText(
          _account.apiBaseUrl,
          style: TextStyle(
            fontSize: 12,
            color: OsmiumMacTheme.secondaryText(context),
          ),
        ),
      ],
    );
  }

  Widget _agreementBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        AgreementPanel(
          gate: _account.agreements,
          open: (document, title) =>
              openAgreementWebView(context, document, title),
          color: OsmiumMacTheme.brand(context),
          foreground: OsmiumMacTheme.secondaryText(context),
          busy: _busy,
        ),
        if (_error case final error?)
          OsmiumText(
            error,
            style: TextStyle(color: OsmiumMacTheme.danger),
          ),
      ],
    );
  }

  Widget _twoFaBody(BuildContext context) {
    final l = context.l10n;
    final cooldown = _emailFactor.seconds;
    final destination = _emailFactor.destination;
    final secondary = MacosTheme.of(context).typography.body.color;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        OsmiumText(
          _emailFactor.selected ? l.factorEmailCode : l.factorOtp,
          style: TextStyle(fontWeight: FontWeight.w600, color: secondary),
        ),
        OsmiumField(
          controller: _code,
          placeholder: l.enter6DigitCode,
          enabled: !_busy,
          onSubmitted: (_) => _verifyTwoFa(),
        ),
        if (destination != null)
          OsmiumText(
            '${l.factorEmailSent} $destination',
            style: TextStyle(fontSize: 12, color: secondary),
          ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (destination != null)
              OsmiumButton(
                controlSize: ControlSize.large,
                secondary: true,
                onPressed: _busy
                    ? null
                    : () {
                        _code.clear();
                        setState(() {
                          _emailFactor.selected = !_emailFactor.selected;
                          _error = null;
                        });
                      },
                child: OsmiumText(
                  _emailFactor.selected ? l.factorPhoneUseCode : l.factorEmailExisting,
                ),
              ),
            OsmiumButton(
              controlSize: ControlSize.large,
              secondary: true,
              onPressed: cooldown > 0 || _busy ? null : _sendFactorEmail,
              child: OsmiumText(
                cooldown > 0
                    ? '${l.factorEmailRetry} (${cooldown}s)'
                    : destination == null
                    ? l.factorEmailSend
                    : l.factorEmailRetry,
              ),
            ),
          ],
        ),
        if (_error case final error?)
          OsmiumText(
            error,
            style: TextStyle(color: OsmiumMacTheme.danger),
          ),
      ],
    );
  }

  Widget _errorBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: OsmiumText(
        _error ?? appStrings.signInFailed,
        style: TextStyle(color: OsmiumMacTheme.danger),
      ),
    );
  }
}
