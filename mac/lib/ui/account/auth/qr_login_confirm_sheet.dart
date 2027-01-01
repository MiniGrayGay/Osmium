import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_ui/macos_ui.dart';

import '../../../core/strings.dart';
import '../../../core/constants/osmium_constants.dart';
import '../../../core/models/account_models.dart';
import '../../../state/app_controller.dart';
import '../../session/captcha_webview_page.dart';
import '../../theme/osmium_mac_theme.dart';
import '../../theme/osmium_typography.dart';
import '../../widgets/osmium_card.dart';
import '../../widgets/osmium_dialogs.dart';

enum _QrConfirmStage { verifying, awaitingConfirm, submitting, confirmed, error }

/// macOS counterpart of the mobile QR confirmation flow. The deep-link route
/// passes a validated [QrParsedRequest] here, and this sheet owns registration,
/// app verification, cooldown handling, confirmation, and cancellation.
class QrLoginConfirmSheet extends ConsumerStatefulWidget {
  const QrLoginConfirmSheet({super.key, required this.request});

  final QrParsedRequest request;

  @override
  ConsumerState<QrLoginConfirmSheet> createState() => _QrLoginConfirmSheetState();
}

class _QrLoginConfirmSheetState extends ConsumerState<QrLoginConfirmSheet> {
  static const _minimumCooldownSec = 3;

  _QrConfirmStage _stage = _QrConfirmStage.verifying;
  QrConfirmTicket? _ticket;
  String? _error;
  DateTime? _unlockAt;
  Timer? _cooldownTimer;
  int _cooldownSec = _minimumCooldownSec;
  bool _resolvedOnServer = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_runVerificationHandshake());
    });
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    final ticket = _ticket;
    if (ticket != null && !_resolvedOnServer && !_submitting) {
      _resolvedOnServer = true;
      unawaited(
        ref.read(accountServiceProvider).confirmMobileQrLogin(
          qid: ticket.qrId,
          confirmToken: ticket.confirmToken,
          approve: false,
        ),
      );
    }
    super.dispose();
  }

  Future<void> _runVerificationHandshake() async {
    if (!mounted) return;
    final service = ref.read(accountServiceProvider);
    try {
      final registration = await service.registerMobileQrLogin(widget.request);
      if (!mounted) return;
      if (!registration.ok || registration.data == null) {
        _fail(registration.message.isNotEmpty
            ? registration.message
            : context.l10n.qrSignInFailedRefreshTheCode);
        return;
      }

      final verify = await service.requestQrVerifyChallenge(registration.data!);
      if (!mounted) return;

      Map<String, dynamic>? ticketMap;
      if (verify.needsCaptcha && verify.challenge != null) {
        ticketMap = await Navigator.of(context).push<Map<String, dynamic>>(
          CupertinoPageRoute(
            builder: (_) => CaptchaWebViewPage(
              challenge: verify.challenge!,
              accountService: service,
            ),
          ),
        );
        if (!mounted) return;
        if (ticketMap == null) {
          Navigator.of(context).pop(false);
          return;
        }
      } else if (verify.ok && verify.data != null) {
        ticketMap = verify.data;
      } else {
        _fail(verify.message.isNotEmpty
            ? verify.message
            : context.l10n.qrSignInFailedRefreshTheCode);
        return;
      }

      final ticket = QrConfirmTicket.fromJson(ticketMap!);
      if (ticket.qrId.isEmpty || ticket.confirmToken.isEmpty) {
        _fail(context.l10n.qrSignInFailedRefreshTheCode);
        return;
      }
      final now = DateTime.now().millisecondsSinceEpoch;
      final serverUnlock = ticket.confirmUnlockAtMs > now
          ? ((ticket.confirmUnlockAtMs - now) / 1000).ceil()
          : 0;
      final initialCooldown = [
        _minimumCooldownSec,
        ticket.confirmDelaySec,
        serverUnlock,
      ].reduce((a, b) => a > b ? a : b);
      setState(() {
        _ticket = ticket;
        _stage = _QrConfirmStage.awaitingConfirm;
        _error = null;
      });
      _startCooldown(initialCooldown);
    } catch (error) {
      if (mounted) _fail(error.toString());
    }
  }

  void _startCooldown(int seconds) {
    _cooldownTimer?.cancel();
    final safeSeconds = seconds < 1 ? 1 : seconds;
    _unlockAt = DateTime.now().add(Duration(seconds: safeSeconds));
    setState(() => _cooldownSec = safeSeconds);
    _cooldownTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      final remaining = _unlockAt!.difference(DateTime.now()).inMilliseconds;
      if (remaining <= 0) {
        timer.cancel();
        setState(() => _cooldownSec = 0);
      } else {
        final next = (remaining / 1000).ceil();
        if (next != _cooldownSec) setState(() => _cooldownSec = next);
      }
    });
  }

  void _fail(String message) {
    if (!mounted) return;
    _cooldownTimer?.cancel();
    setState(() {
      _stage = _QrConfirmStage.error;
      _error = message.isEmpty ? context.l10n.qrSignInFailedRefreshTheCode : message;
    });
  }

  Future<void> _confirm() async {
    final ticket = _ticket;
    if (ticket == null ||
        _cooldownSec > 0 ||
        _stage != _QrConfirmStage.awaitingConfirm ||
        _submitting) {
      return;
    }
    _submitting = true;
    setState(() {
      _stage = _QrConfirmStage.submitting;
      _error = null;
    });
    final result = await ref.read(accountServiceProvider).confirmMobileQrLogin(
          qid: ticket.qrId,
          confirmToken: ticket.confirmToken,
          approve: true,
        );
    if (!mounted) return;
    _submitting = false;
    if (result.ok) {
      _resolvedOnServer = true;
      _cooldownTimer?.cancel();
      setState(() => _stage = _QrConfirmStage.confirmed);
      await Future<void>.delayed(const Duration(milliseconds: 800));
      if (mounted) Navigator.of(context).pop(true);
      return;
    }
    if (result.code == OsmiumErrorCode.qrConfirmCooldown ||
        result.httpStatusCode == 425) {
      final retryAfter = (result.data?['retry_after'] as num?)?.toInt() ?? 2;
      setState(() => _stage = _QrConfirmStage.awaitingConfirm);
      _startCooldown(retryAfter);
      return;
    }
    _resolvedOnServer = true;
    _fail(result.message.isNotEmpty
        ? result.message
        : context.l10n.qrSignInFailedRefreshTheCode);
  }

  Future<void> _cancel() async {
    if (_submitting) return;
    final ticket = _ticket;
    if (ticket != null && !_resolvedOnServer) {
      _resolvedOnServer = true;
      _cooldownTimer?.cancel();
      await ref.read(accountServiceProvider).confirmMobileQrLogin(
            qid: ticket.qrId,
            confirmToken: ticket.confirmToken,
            approve: false,
          );
    }
    if (mounted) Navigator.of(context).pop(false);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final ticket = _ticket;
    final submitting = _stage == _QrConfirmStage.submitting;
    final waiting = _stage == _QrConfirmStage.awaitingConfirm;
    final canConfirm = waiting && _cooldownSec == 0 && !submitting;
    return OsmiumSheet(
      title: l.confirmSignInOnYourPhone,
      width: 620,
      actions: [
        OsmiumButton(
          controlSize: ControlSize.large,
          secondary: true,
          onPressed: submitting ? null : _cancel,
          child: OsmiumText(l.actionCancel),
        ),
        if (waiting)
          OsmiumButton(
            controlSize: ControlSize.large,
            onPressed: canConfirm ? _confirm : null,
            child: OsmiumText(
              _cooldownSec > 0 ? '${l.checkTheSignInDetailsBeforeConfirming} ($_cooldownSec)' : l.actionConfirm,
            ),
          ),
      ],
      child: switch (_stage) {
        _QrConfirmStage.verifying => const Center(child: CupertinoActivityIndicator()),
        _QrConfirmStage.awaitingConfirm || _QrConfirmStage.submitting =>
          _buildDetails(context, ticket!),
        _QrConfirmStage.confirmed => Center(child: OsmiumText(l.confirmSignInOnYourPhone)),
        _QrConfirmStage.error => _buildError(context),
      },
    );
  }

  Widget _buildDetails(BuildContext context, QrConfirmTicket ticket) {
    final info = ticket.pcInfo;
    final muted = OsmiumMacTheme.secondaryText(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        OsmiumText(
          info.deviceName.isEmpty ? 'Osmium PC' : info.deviceName,
          style: MacosTheme.of(context).typography.title2,
        ),
        if (info.osVersion.isNotEmpty)
          OsmiumText(info.osVersion, style: TextStyle(color: muted)),
        if (ticket.isExternal)
          OsmiumText(context.l10n.uiQrExternal, style: TextStyle(color: muted)),
        OsmiumCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              OsmiumText(
                'IP: ${info.ipMasked.isEmpty ? '-' : info.ipMasked}',
                style: TextStyle(color: muted),
              ),
              OsmiumText(
                context.l10n.uiQrLocation(
                  info.ipLocation.isEmpty ? context.l10n.unknownLocation : info.ipLocation,
                ),
                style: TextStyle(color: muted),
              ),
              if (info.deviceId.isNotEmpty)
                OsmiumText(
                  context.l10n.uiQrDevice(info.deviceId),
                  style: TextStyle(color: muted),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildError(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        OsmiumText(_error ?? context.l10n.qrSignInFailedRefreshTheCode),
        OsmiumText(context.l10n.signInFailed),
      ],
    );
  }
}
