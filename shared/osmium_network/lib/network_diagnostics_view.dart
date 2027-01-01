import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'diagnostic_report.dart';
import 'network_diagnostics.dart';
import 'relay_diagnostics.dart';
import 'server_probe.dart' show EdgeSource;

class NetworkDiagnosticsView extends StatefulWidget {
  const NetworkDiagnosticsView({
    super.key,
    required this.labels,
    required this.directory,
    required this.foreground,
    required this.secondary,
    required this.dark,
    required this.panel,
    required this.button,
    this.infoBar,
    this.alert,
  });

  final Map<String, String> labels;
  final RelayDiagnosticChannel directory;
  final Color foreground;
  final Color secondary;
  final bool dark;
  final Widget Function(Widget child) panel;
  final Widget Function(String text, VoidCallback? pressed, {required bool primary}) button;
  final Widget Function(String title, String message, VoidCallback close)? infoBar;
  final Future<void> Function(String title, String message)? alert;

  @override
  State<NetworkDiagnosticsView> createState() => _NetworkDiagnosticsViewState();
}

class _NetworkDiagnosticsViewState extends State<NetworkDiagnosticsView> {
  final _results = <NetworkCheck, DiagnosticReport>{};
  final _nodes = <RelayDiagnosticResult>[];
  final _expanded = <String>{};
  final _scroll = ScrollController();
  NetworkDiagnostics? _network;
  RelayDiagnostics? _relays;
  Timer? _copiedUntil;
  String? _notice;
  bool _busy = true;
  bool _copied = false;
  bool _global = false;
  bool _relayOnly = false;
  bool _stopped = false;
  double _stoppedAt = 0;
  int _relayTotal = 0;
  int _relayFinished = 0;
  bool _expandNew = false;
  int _run = 0;

  String label(String key) => widget.labels[key]!;
  String _title(NetworkCheck check) {
    if (check == NetworkCheck.relays && _global) return label('AllRelays');
    return label(check.name[0].toUpperCase() + check.name.substring(1));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_start());
    });
  }

  @override
  void dispose() {
    _run++;
    _network?.close();
    _relays?.close();
    _copiedUntil?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _stop() {
    _run++;
    _network?.close();
    _relays?.close();
    const stopped = DiagnosticReport(NetworkVerdict.skipped, 'Stopped', 'Stopped by the user.');
    setState(() {
      _stoppedAt = _progress;
      _busy = false;
      _stopped = true;
      for (final check in NetworkCheck.values) {
        if (_results[check]?.running ?? true) _results[check] = stopped;
      }
      _finishPending(stopped);
    });
  }

  void _finishPending(DiagnosticReport report) {
    for (final node in _nodes) {
      if (node.report.running) {
        _nodes[node.index] = RelayDiagnosticResult(
          node.index,
          node.name,
          node.region,
          node.candidate,
          report,
        );
      }
    }
  }

  Future<void> _start({bool relayOnly = false, bool all = false}) async {
    if (all && !widget.directory.authenticated()) {
      await _warn(widget.directory.socket() == null ? 'DisconnectedHelp' : 'LoginHelp');
      return;
    }
    final generation = ++_run;
    bool active() => mounted && generation == _run;
    _relays?.close();
    _network?.close();
    _copiedUntil?.cancel();
    final relays = _relays = RelayDiagnostics();
    final network = _network = NetworkDiagnostics();
    setState(() {
      _relayTotal = _relayFinished = 0;
      _global = all;
      _relayOnly = relayOnly;
      _busy = true;
      _stopped = _copied = false;
      _notice = null;
      _nodes.clear();
      _expanded.removeWhere((key) => key.startsWith('node-'));
      if (!relayOnly) {
        _results.clear();
        _expanded.clear();
        _expandNew = false;
      }
      _results.remove(NetworkCheck.relays);
    });
    if (!relayOnly && _scroll.hasClients) _scroll.jumpTo(0);
    Future<void> checkRelays() async {
      final result = await relays.run(widget.directory, all, (node) {
        if (!active()) return;
        setState(() {
          if (node.index == _nodes.length) {
            _nodes.add(node);
            if (_expandNew) _expanded.add('node-${node.index}');
          } else {
            _nodes[node.index] = node;
          }
          _relayTotal = math.max(_relayTotal, math.max(node.expected, _nodes.length));
          if (!node.report.running) _relayFinished++;
        });
      });
      if (!active()) return;
      setState(() {
        _finishPending(
          const DiagnosticReport(NetworkVerdict.skipped, 'Stopped', 'The signaling channel changed.'),
        );
        _results[NetworkCheck.relays] = result;
      });
    }

    try {
      await Future.wait([
        if (!relayOnly)
          network.run((id, result) {
            if (active()) setState(() => _results[id] = result);
          }),
        checkRelays(),
      ]);
    } catch (_) {
      if (active())
        _finishPending(const DiagnosticReport(NetworkVerdict.failed, 'Failed', 'Probe interrupted.'));
    } finally {
      network.close();
      relays.close();
    }
    if (!active()) return;
    setState(() {
      for (final id in NetworkCheck.values) {
        _results.putIfAbsent(
          id,
          () => const DiagnosticReport(NetworkVerdict.failed, 'Failed', 'Check did not finish.'),
        );
      }
      _busy = false;
    });
    final issues = _results.entries.where(
      (e) => (!relayOnly || e.key == NetworkCheck.relays) && e.value.problem,
    );
    if (issues.isEmpty) return;
    final relay = _results[NetworkCheck.relays]!;
    final key = issues.any((e) => e.value.label == 'Certificate')
        ? 'CertHelp'
        : issues.any((e) => e.key != NetworkCheck.relays)
        ? 'Help'
        : switch (relay.label) {
            'Login' => 'LoginHelp',
            'Disconnected' => 'DisconnectedHelp',
            _ => 'RelayHelp',
          };
    await _warn(key);
  }

  Future<void> _warn(String key) async {
    if (widget.infoBar != null) {
      setState(() => _notice = key);
    } else if (ModalRoute.of(context)?.isCurrent ?? true) {
      await widget.alert?.call(label('Problems'), label(key));
    }
  }

  Future<void> _copy() async {
    final generation = _run;
    final lines = [
      'Osmium network diagnostics',
      for (final check in NetworkCheck.values)
        if (_results[check] case final result?) '[${result.verdict.name}] ${result.log}',
      for (final node in _nodes) '[${node.report.verdict.name}] ${node.report.log}',
    ];
    try {
      await Clipboard.setData(ClipboardData(text: lines.join('\n\n')));
    } catch (_) {
      if (mounted && generation == _run) await _warn('CopyFailed');
      return;
    }
    if (!mounted || generation != _run) return;
    setState(() => _copied = true);
    _copiedUntil?.cancel();
    _copiedUntil = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  void _toggleAll(bool expand) {
    setState(() {
      _expandNew = expand;
      _expanded.clear();
      if (!expand) return;
      _expanded.addAll(NetworkCheck.values.map((id) => id.name));
      _expanded.addAll(_nodes.map((e) => 'node-${e.index}'));
    });
  }

  double get _progress {
    if (!_busy) return _stopped ? _stoppedAt : 1;
    final measured = _relayTotal == 0 ? 0.0 : _relayFinished / _relayTotal;
    if (_relayOnly) return measured.clamp(0.0, 0.99);
    final fraction = _results.containsKey(NetworkCheck.relays) ? 0.0 : measured;
    return ((_results.length + fraction) / NetworkCheck.values.length).clamp(0.0, 0.99);
  }

  String _value(DiagnosticReport report) => switch (report.label) {
    'Latency' when report.edge != null => '${label('ApiResponse')}  ${report.value} ${label('Latency')}',
    'Latency' || 'Dbm' => '${report.value} ${label(report.label)}',
    'Bars' || 'Reachable' => '${report.value}/${report.total} ${label(report.label)}',
    _ => label(report.label),
  };

  Widget _row(String id, String title, DiagnosticReport? report, {String? subtitle, bool divider = false}) {
    final edge = report?.edge;
    if (edge != null) {
      String time(int? ms, String empty) => ms == null ? label(empty) : '$ms ${label('Latency')}';
      final region = edge.source == EdgeSource.candidate ? 'EdgeCandidate' : 'EdgeRegion';
      final pingStatus = edge.echoAttempted ? 'PingNoReply' : 'MetricUnavailable';
      subtitle = switch (edge.source) {
        EdgeSource.indirect => label('EdgeIndirect'),
        EdgeSource.unverified => label('EdgeUnverified'),
        _ => '${label('TcpPing')}  ${time(edge.tcpMs, 'MetricUnavailable')}      '
            '${label('Ping')}  ${time(edge.pingMs, pingStatus)}\n'
            '${label(region)}  ${edge.region ?? label('UnknownRegion')}',
      };
    }
    final expanded = _expanded.contains(id);
    final tone = switch (report?.verdict) {
      NetworkVerdict.passed => widget.dark ? const Color(0xff60d98e) : const Color(0xff128140),
      NetworkVerdict.failed => widget.dark ? const Color(0xffff928d) : const Color(0xffb82931),
      NetworkVerdict.partial => widget.dark ? const Color(0xffffcb65) : const Color(0xff986000),
      _ => widget.secondary,
    };
    final busy = report == null || report.running;
    final value = report == null ? label('Running') : _value(report);
    final indicator = busy
        ? SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(strokeWidth: 2, color: widget.secondary),
          )
        : Icon(
            switch (report.verdict) {
              NetworkVerdict.passed => Icons.check_rounded,
              NetworkVerdict.failed => Icons.error_outline_rounded,
              NetworkVerdict.partial => Icons.warning_amber_rounded,
              _ => Icons.remove_rounded,
            },
            size: 21,
            color: tone,
          );
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    final duration = Duration(milliseconds: disableMotion ? 0 : 180);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (divider)
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 17),
            color: widget.foreground.withValues(alpha: .065),
          ),
        Semantics(
          button: true,
          expanded: expanded,
          hint: label(expanded ? 'Collapse' : 'Expand'),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              key: ValueKey('check-$id'),
              borderRadius: BorderRadius.circular(16),
              onTap: () => setState(() {
                if (expanded) {
                  _expanded.remove(id);
                  _expandNew = false;
                } else {
                  _expanded.add(id);
                }
              }),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final stack =
                        constraints.maxWidth < (edge == null ? 280 : 402) || MediaQuery.textScalerOf(context).scale(14) > 18;
                    final name = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: DefaultTextStyle.of(this.context).style.copyWith(
                            color: widget.foreground,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            height: 1.42,
                          ),
                        ),
                        if (subtitle != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Text(
                              subtitle,
                              style: DefaultTextStyle.of(this.context).style
                                  .copyWith(fontSize: 12.5, color: widget.secondary, height: 1.4),
                            ),
                          ),
                      ],
                    );
                    final status = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            value,
                            textAlign: TextAlign.end,
                            style: DefaultTextStyle.of(this.context).style.copyWith(
                              fontWeight: FontWeight.w500,
                              color: tone,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ),
                        const SizedBox(width: 7),
                        SizedBox.square(dimension: 21, child: Center(child: indicator)),
                      ],
                    );
                    return Row(
                      children: [
                        Expanded(
                          child: stack
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [name, const SizedBox(height: 6), status],
                                )
                              : Row(
                                  children: [
                                    Expanded(child: name),
                                    const SizedBox(width: 8),
                                    ConstrainedBox(
                                      constraints: BoxConstraints(maxWidth: constraints.maxWidth * .44),
                                      child: status,
                                    ),
                                  ],
                                ),
                        ),
                        const SizedBox(width: 5),
                        AnimatedRotation(
                          turns: expanded ? .5 : 0,
                          duration: duration,
                          child: Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: widget.secondary),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: duration,
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: expanded
              ? Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(14, 0, 14, 13),
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: widget.foreground.withValues(alpha: .055),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Material(
                    type: MaterialType.transparency,
                    child: SelectableText(
                      report?.log ?? label('TestingLog'),
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontFamilyFallback: const ['Menlo', 'Consolas', 'OsmiumDesktop', 'OsmiumGlobalFont'],
                        color: widget.foreground,
                        fontSize: 12.5,
                        height: 1.55,
                      ),
                    ),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 550;
    final allExpanded = _expanded.length == NetworkCheck.values.length + _nodes.length;
    final header = _busy
        ? _relayOnly
              ? 'RelaysRunning'
              : 'Testing'
        : _stopped
        ? 'Stopped'
        : 'Complete';
    final relays = _results[NetworkCheck.relays];
    final tested = _relayFinished;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 748),
        child: ListView.builder(
          controller: _scroll,
          padding: EdgeInsets.fromLTRB(
            compact ? 15 : 26,
            8,
            compact ? 15 : 26,
            32 + MediaQuery.paddingOf(context).bottom,
          ),
          itemCount: 2 + _nodes.length,
          itemBuilder: (context, i) {
            if (i >= 2) {
              final node = _nodes[i - 2];
              final region = node.region.isEmpty ? label('UnknownRegion') : node.region;
              return Padding(
                padding: const EdgeInsets.only(top: 7),
                child: widget.panel(
                  _row(
                    'node-${node.index}',
                    node.name,
                    node.report,
                    subtitle: _global && node.candidate ? '$region - ${label("Candidate")}' : region,
                  ),
                ),
              );
            }
            if (i == 1) {
              return Padding(
                padding: const EdgeInsets.only(top: 18),
                child: widget.panel(
                  Column(
                    children: [
                      _row(
                        NetworkCheck.relays.name,
                        _title(NetworkCheck.relays),
                        relays,
                        subtitle: relays == null && _nodes.isNotEmpty ? '$tested/${_nodes.length}' : null,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                        child: SizedBox(
                          width: double.infinity,
                          child: widget.button(
                            label(
                              _busy && _relayOnly
                                  ? 'Stop'
                                  : _global
                                  ? 'RunCandidates'
                                  : 'RunGlobal',
                            ),
                            _busy
                                ? (_relayOnly ? _stop : null)
                                : () => _start(relayOnly: true, all: !_global),
                            primary: false,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                Text(
                  label(header),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: compact ? 22 : 26,
                    fontWeight: FontWeight.w700,
                    color: widget.foreground,
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: _Gauge(progress: _progress, dark: widget.dark, color: widget.foreground),
                ),
                const SizedBox(height: 18),
                if (_notice != null && widget.infoBar != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: widget.infoBar!(
                      label('Problems'),
                      label(_notice!),
                      () => setState(() => _notice = null),
                    ),
                  ),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    widget.button(
                      label(_busy ? 'Stop' : 'Retry'),
                      _busy ? _stop : () => _start(),
                      primary: !_busy,
                    ),
                    widget.button(label(_copied ? 'Copied' : 'Copy'), _busy ? null : _copy, primary: false),
                  ],
                ),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 3, 8),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        label('Checks'),
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: widget.foreground),
                      ),
                      widget.button(
                        label(allExpanded ? 'CollapseAll' : 'ExpandAll'),
                        () => _toggleAll(!allExpanded),
                        primary: false,
                      ),
                    ],
                  ),
                ),
                widget.panel(
                  Column(
                    children: [
                      for (final id in NetworkCheck.values)
                        if (id != NetworkCheck.relays)
                          _row(id.name, _title(id), _results[id], divider: id.index > 0),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Gauge extends StatelessWidget {
  const _Gauge({required this.progress, required this.dark, required this.color});
  final double progress;
  final bool dark;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final width = (MediaQuery.sizeOf(context).height * .285).clamp(164.0, 248.0);
    return SizedBox(
      width: width,
      child: AspectRatio(
        aspectRatio: 1 / .9,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: progress),
          duration: Duration(milliseconds: MediaQuery.disableAnimationsOf(context) ? 0 : 300),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) => CustomPaint(
            painter: _GaugePainter(value, dark),
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(top: width * .1),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${(value * 100).round()}%',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      fontSize: width * .20,
                      color: color,
                      height: 1,
                      fontWeight: FontWeight.w600,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  const _GaugePainter(this.fraction, this.dark);
  final double fraction;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.width * .47;
    final center = Offset(size.width / 2, size.width / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);
    const start = math.pi * .75;
    const sweep = math.pi * 1.5;
    const accent = Color(0xffffdd45);
    final brush = Paint()
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * .029
      ..color = dark ? const Color(0xff444448) : const Color(0xffe6e6e8);
    canvas.drawArc(rect, start, sweep, false, brush);
    brush.color = accent;
    if (fraction > 0) canvas.drawArc(rect, start, sweep * fraction, false, brush);
    brush.strokeWidth = size.width * .008;
    for (var i = 0; i < 60; i++) {
      final angle = math.pi * 2 * i / 60;
      final vector = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(
        center + vector * (radius * .745),
        center + vector * (radius * (i % 5 == 0 ? .813 : .795)),
        brush,
      );
    }
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) =>
      fraction != oldDelegate.fraction || dark != oldDelegate.dark;
}
