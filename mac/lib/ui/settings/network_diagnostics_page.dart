import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:macos_ui/macos_ui.dart';
import 'package:osmium_network/network_diagnostics_view.dart';

import '../../core/strings.dart';
import '../../state/app_controller.dart';
import '../theme/osmium_mac_theme.dart';
import '../theme/osmium_typography.dart';
import '../widgets/osmium_card.dart';
import '../widgets/server_info_bar.dart';

class NetworkDiagnosticsPage extends ConsumerWidget {
  const NetworkDiagnosticsPage({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context)
          .push<void>(CupertinoPageRoute<void>(builder: (_) => const NetworkDiagnosticsPage()));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final labels = <String, String>{
      'Open': l.networkTestOpen,
      'Testing': l.networkTestTesting,
      'Complete': l.networkTestComplete,
      'RelaysRunning': l.networkTestRelaysRunning,
      'Checks': l.networkTestChecks,
      'Retry': l.networkTestRetry,
      'Copy': l.networkTestCopy,
      'Copied': l.networkTestCopied,
      'CopyFailed': l.networkTestCopyFailed,
      'ExpandAll': l.networkTestExpandAll,
      'CollapseAll': l.networkTestCollapseAll,
      'Expand': l.networkTestExpand,
      'Collapse': l.networkTestCollapse,
      'Problems': l.networkTestProblems,
      'Help': l.networkTestHelp,
      'RelayHelp': l.networkTestRelayHelp,
      'Access': l.networkTestAccess,
      'Signal': l.networkTestSignal,
      'Dns': l.networkTestDns,
      'Security': l.networkTestSecurity,
      'MainlandLatency': l.networkTestMainlandLatency,
      'InternationalLatency': l.networkTestInternationalLatency,
      'MainlandHealth': l.networkTestMainlandHealth,
      'InternationalHealth': l.networkTestInternationalHealth,
      'Relays': l.networkTestRelays,
      'AllRelays': l.networkTestAllRelays,
      'RunGlobal': l.networkTestRunGlobal,
      'RunCandidates': l.networkTestRunCandidates,
      'Candidate': l.networkTestCandidate,
      'Stop': l.networkTestStop,
      'Stopped': l.networkTestStopped,
      'Connected': l.networkTestConnected,
      'Offline': l.networkTestOffline,
      'Portal': l.networkTestPortal,
      'Denied': l.networkTestDenied,
      'Unknown': l.networkTestUnknown,
      'UnknownRegion': l.networkTestUnknownRegion,
      'Wired': l.networkTestWired,
      'Passed': l.networkTestPassed,
      'Partial': l.networkTestPartial,
      'Failed': l.networkTestFailed,
      'Certificate': l.networkTestCertificate,
      'Available': l.networkTestAvailable,
      'Unavailable': l.networkTestUnavailable,
      'NoReport': l.networkTestNoReport,
      'Running': l.networkTestRunning,
      'Disconnected': l.networkTestDisconnected,
      'Login': l.networkTestLogin,
      'Busy': l.networkTestBusy,
      'Timeout': l.networkTestTimeout,
      'NoNodes': l.networkTestNoNodes,
      'NodeOffline': l.networkTestNodeOffline,
      'Ineligible': l.networkTestIneligible,
      'Paused': l.networkTestPaused,
      'TcpPing': l.serverPlanTcpPing,
      'Ping': l.serverPlanPing,
      'EdgeRegion': l.serverPlanEdgeRegion,
      'EdgeCandidate': l.serverPlanEdgeCandidate,
      'EdgeIndirect': l.serverPlanEdgeIndirect,
      'EdgeUnverified': l.serverPlanEdgeUnverified,
      'PingNoReply': l.serverPlanPingNoReply,
      'MetricUnavailable': l.serverPlanMetricUnavailable,
      'ApiResponse': l.serverPlanResponse,
      'Latency': l.networkTestLatency,
      'Dbm': l.networkTestDbm,
      'Bars': l.networkTestBars,
      'Reachable': l.networkTestReachable,
      'LoginHelp': l.networkTestLoginHelp,
      'DisconnectedHelp': l.networkTestDisconnectedHelp,
      'TestingLog': l.networkTestTestingLog,
      'CertHelp': l.serverPlanCertHelp,
    };
    final directory = ref.read(signalingClientProvider).relayDiagnostics;
    final dark = OsmiumMacTheme.isDark(context);
    return ColoredBox(
      color: dark ? OsmiumMacTheme.windowBackdropDark : OsmiumMacTheme.windowBackdropLight,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Row(
                children: [
                  Expanded(
                    child: OsmiumText(l.serverPlanDetails, style: MacosTheme.of(context).typography.headline),
                  ),
                  OsmiumButton(
                    secondary: true,
                    onPressed: () => Navigator.of(context).pop(),
                    child: OsmiumText(l.serverPlanClosed),
                  ),
                ],
              ),
            ),
            Expanded(
              child: NetworkDiagnosticsView(
                labels: labels,
                dark: dark,
                directory: directory,
                foreground: MacosTheme.of(context).typography.body.color!,
                secondary: OsmiumMacTheme.secondaryText(context),
                panel: (child) => OsmiumCard(padding: EdgeInsets.zero, child: child),
                button: (label, pressed, {required primary}) => OsmiumButton(
                  secondary: !primary,
                  onPressed: pressed,
                  controlSize: ControlSize.large,
                  child: OsmiumText(label),
                ),
                infoBar: (title, message, close) =>
                    ServerInfoBar(title: title, message: message, onClose: close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
