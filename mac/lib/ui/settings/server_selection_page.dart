import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_ui/macos_ui.dart';
import 'package:osmium_network/official_servers.dart';
import 'package:osmium_network/server_picker.dart';

import '../../core/strings.dart';
import '../../services/signaling/signaling_client.dart';
import '../../state/app_controller.dart';
import '../theme/osmium_mac_theme.dart';
import '../theme/osmium_typography.dart';
import '../widgets/osmium_card.dart';
import '../widgets/osmium_dialogs.dart';
import '../widgets/server_info_bar.dart';

class ServerSelectionPage extends ConsumerWidget {
  const ServerSelectionPage({super.key, this.onSelected});

  final VoidCallback? onSelected;

  static Future<void> open(BuildContext context) =>
      Navigator.of(context)
          .push<void>(CupertinoPageRoute<void>(builder: (_) => const ServerSelectionPage()));

  Future<ServerText?> _commit(BuildContext context, WidgetRef ref, String address) async {
    final normalized = SignalingClient.normalizeServerOverride(address);
    if (onSelected != null) {
      final repo = ref.read(settingsRepositoryProvider);
      if (!await repo.saveInitialServer(normalized)) return ServerText.saveError;
      if (context.mounted) onSelected!();
      return null;
    }
    final app = ref.read(appControllerProvider);
    if (!app.canChangeAccount) return ServerText.busy;
    if (normalized != app.settings.signalingServerOverride) {
      await app.updateSettings(app.settings.copyWith(signalingServerOverride: normalized));
      if (app.settings.signalingServerOverride != normalized) {
        return app.canChangeAccount ? ServerText.saveError : ServerText.busy;
      }
    }
    if (context.mounted) Navigator.of(context).pop();
    return null;
  }

  String? _validate(BuildContext context, String raw) =>
      OfficialServers.normalizeInput(raw) == null ? context.l10n.serverPlanInvalidAddress : null;

  String _label(BuildContext context, ServerText label) {
    final l = context.l10n;
    return switch (label) {
      ServerText.title => l.serverPlanTitle,
      ServerText.subtitle => l.serverPlanSubtitle,
      ServerText.optimized => l.serverPlanOptimized,
      ServerText.international => l.serverPlanInternational,
      ServerText.optimizedDetail => l.serverPlanOptimizedDetail,
      ServerText.internationalDetail => l.serverPlanInternationalDetail,
      ServerText.select => l.serverPlanSelect,
      ServerText.current => l.serverPlanCurrent,
      ServerText.change => l.serverPlanChange,
      ServerText.custom => l.serverPlanCustom,
      ServerText.customTitle => l.serverPlanCustomTitle,
      ServerText.customHint => l.serverPlanCustomHint,
      ServerText.privateWarning => l.serverPlanPrivateWarning,
      ServerText.httpWarning => l.serverPlanHttpWarning,
      ServerText.identityError => l.serverPlanIdentityError,
      ServerText.invalidAddress => l.serverPlanInvalidAddress,
      ServerText.tcpPing => l.serverPlanTcpPing,
      ServerText.ping => l.serverPlanPing,
      ServerText.edgeRegion => l.serverPlanEdgeRegion,
      ServerText.edgeCandidate => l.serverPlanEdgeCandidate,
      ServerText.edgeIndirect => l.serverPlanEdgeIndirect,
      ServerText.edgeUnverified => l.serverPlanEdgeUnverified,
      ServerText.pingNoReply => l.serverPlanPingNoReply,
      ServerText.metricUnavailable => l.serverPlanMetricUnavailable,
      ServerText.response => l.serverPlanResponse,
      ServerText.checking => l.serverPlanChecking,
      ServerText.checkingShort => l.serverPlanCheckingShort,
      ServerText.retry => l.serverPlanRetry,
      ServerText.details => l.serverPlanDetails,
      ServerText.hide => l.serverPlanHide,
      ServerText.copy => l.serverPlanCopy,
      ServerText.copied => l.serverPlanCopied,
      ServerText.samples => l.serverPlanSamples,
      ServerText.first => l.serverPlanFirst,
      ServerText.local => l.serverPlanLocal,
      ServerText.gateway => l.serverPlanGateway,
      ServerText.mainland => l.serverPlanMainland,
      ServerText.hongKongMacau => l.serverPlanHongKongMacau,
      ServerText.taiwan => l.serverPlanTaiwan,
      ServerText.other => l.serverPlanOther,
      ServerText.unknown => l.serverPlanUnknown,
      ServerText.dns => l.serverPlanDns,
      ServerText.timeout => l.serverPlanTimeout,
      ServerText.tls => l.serverPlanTls,
      ServerText.redirect => l.serverPlanRedirect,
      ServerText.denied => l.serverPlanDenied,
      ServerText.service => l.serverPlanService,
      ServerText.network => l.serverPlanNetwork,
      ServerText.invalid => l.serverPlanInvalid,
      ServerText.offline => l.serverPlanOffline,
      ServerText.split => l.serverPlanSplit,
      ServerText.warnIntl => l.serverPlanWarnIntl,
      ServerText.warnIntlBody => l.serverPlanWarnIntlBody,
      ServerText.warnProxy => l.serverPlanWarnProxy,
      ServerText.warnProxyBody => l.serverPlanWarnProxyBody,
      ServerText.warnSlow => l.serverPlanWarnSlow,
      ServerText.warnSlowBody => l.serverPlanWarnSlowBody,
      ServerText.warnUnavailable => l.serverPlanWarnUnavailable,
      ServerText.warnUnavailableBody => l.serverPlanWarnUnavailableBody,
      ServerText.proceed => l.serverPlanProceed,
      ServerText.back => l.serverPlanBack,
      ServerText.cancel => l.serverPlanCancel,
      ServerText.saveError => l.serverPlanSaveError,
      ServerText.busy => l.serverPlanBusy,
      ServerText.summary => l.serverPlanSummary,
      ServerText.ms => l.serverPlanMs,
      ServerText.restricted => l.serverPlanRestricted,
      ServerText.restrictedBody => l.serverPlanRestrictedBody,
      ServerText.unsafe => l.serverPlanUnsafe,
      ServerText.verify => l.serverPlanVerify,
      ServerText.regionMismatch => l.serverPlanRegionMismatch,
      ServerText.limited => l.serverPlanLimited,
      ServerText.rules => l.serverPlanRules,
      ServerText.closed => l.serverPlanClosed,
      ServerText.unknownDelay => l.serverPlanUnknownDelay,
      ServerText.cert => l.serverPlanCert,
      ServerText.hostMismatch => l.serverPlanHostMismatch,
      ServerText.certHelp => l.serverPlanCertHelp,
      ServerText.mismatchHelp => l.serverPlanMismatchHelp,
      ServerText.portalHelp => l.serverPlanPortalHelp,
      ServerText.networkHelp => l.serverPlanNetworkHelp,
      ServerText.tryAgain => l.serverPlanTryAgain,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final current = onSelected == null
        ? ref.read(appControllerProvider).settings.signalingServerUrl
        : null;
    return ColoredBox(
      color: OsmiumMacTheme.isDark(context)
          ? OsmiumMacTheme.windowBackdropDark
          : OsmiumMacTheme.windowBackdropLight,
      child: SafeArea(
        child: Column(
          children: [
            if (current != null)
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 24, 0),
                  child: OsmiumButton(
                    secondary: true,
                    onPressed: () => Navigator.of(context).pop(),
                    child: OsmiumText(l.serverPlanClosed),
                  ),
                ),
              )
            else
              const SizedBox(height: 26),
            Expanded(
              child: Center(
                child: ServerPicker(
                  current: current,
                  label: (name) => _label(context, name),
                  foreground: MacosTheme.of(context).typography.body.color!,
                  secondary: OsmiumMacTheme.secondaryText(context),
                  panel: (child) => OsmiumCard(padding: const EdgeInsets.all(22), child: child),
                  button: (label, pressed, {required primary}) => OsmiumButton(
                    secondary: !primary,
                    onPressed: pressed,
                    controlSize: ControlSize.large,
                    child: OsmiumText(label),
                  ),
                  custom: () async {
                    final value = await showOsmiumTextInput(
                      context,
                      title: l.serverPlanCustomTitle,
                      accessory: (controller) => ServerTransportSwitch(
                        controller: controller,
                        label: OsmiumText(l.serverPlanUseHttps),
                        toggle: (value, onChanged) => OsmiumSwitch(value: value, onChanged: onChanged),
                      ),
                      helperText: l.serverPlanCustomHint,
                      initial: current != null && !OfficialServers.isOfficial(current)
                          ? current
                          : '',
                      placeholder: OfficialServers.optimized,
                      maxLength: 256,
                      validate: (text) => _validate(context, text),
                    );
                    return value == null ? null : OfficialServers.normalizeInput(value);
                  },
                  infoBar: (title, message, back, proceed) => ServerInfoBar(
                    title: title,
                    message: message,
                    onClose: proceed == null ? back : null,
                    actions: [
                      if (proceed != null) ...[
                        OsmiumButton(onPressed: back, child: OsmiumText(l.serverPlanBack)),
                        OsmiumButton(
                          onPressed: proceed,
                          secondary: true,
                          child: OsmiumText(l.serverPlanProceed),
                        ),
                      ],
                    ],
                  ),
                  commit: (value) => _commit(context, ref, value),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
