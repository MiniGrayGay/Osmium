import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'official_servers.dart';
import 'server_trust.dart';
import 'server_probe.dart';

enum ServerText {
  cert,
  hostMismatch,
  certHelp,
  mismatchHelp,
  portalHelp,
  networkHelp,
  tryAgain,
  restricted,
  restrictedBody,
  unsafe,
  verify,
  regionMismatch,
  limited,
  rules,
  closed,
  unknownDelay,
  title,
  subtitle,
  optimized,
  international,
  optimizedDetail,
  internationalDetail,
  select,
  current,
  change,
  custom,
  customTitle,
  customHint,
  privateWarning,
  httpWarning,
  identityError,
  invalidAddress,
  tcpPing,
  ping,
  edgeRegion,
  edgeCandidate,
  edgeIndirect,
  edgeUnverified,
  pingNoReply,
  metricUnavailable,
  response,
  checking,
  checkingShort,
  retry,
  details,
  hide,
  copy,
  copied,
  samples,
  first,
  local,
  gateway,
  mainland,
  hongKongMacau,
  taiwan,
  other,
  unknown,
  dns,
  timeout,
  tls,
  redirect,
  denied,
  service,
  network,
  invalid,
  offline,
  split,
  warnIntl,
  warnIntlBody,
  warnProxy,
  warnProxyBody,
  warnSlow,
  warnSlowBody,
  warnUnavailable,
  warnUnavailableBody,
  proceed,
  back,
  cancel,
  saveError,
  busy,
  summary,
  ms,
}

typedef ServerAction = Widget Function(String, VoidCallback?, {required bool primary});
typedef ServerPanel = Widget Function(Widget child);
typedef ServerInfoPanel = Widget Function(String, String, VoidCallback, VoidCallback?);

class ServerTransportSwitch extends StatelessWidget {
  const ServerTransportSwitch({super.key, required this.controller, required this.label, required this.toggle});

  final TextEditingController controller;
  final Widget label;
  final Widget Function(bool, ValueChanged<bool>) toggle;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<TextEditingValue>(
    valueListenable: controller,
    builder: (context, value, _) {
      final address = value.text.trim();
      final secure = !address.toLowerCase().startsWith('http://');
      return Row(children: [
        Expanded(child: label),
        toggle(secure, (enabled) {
          final host = address.replaceFirst(RegExp(r'^[a-z]+://', caseSensitive: false), '');
          final text = (enabled ? 'https://' : 'http://') + host;
          controller.value = TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
        }),
      ]);
    },
  );
}

class ServerPicker extends StatefulWidget {
  const ServerPicker({
    super.key,
    required this.label,
    required this.current,
    required this.button,
    required this.panel,
    required this.secondary,
    required this.foreground,
    required this.custom,
    this.confirm,
    this.alert,
    this.infoBar,
    required this.commit,
    this.showTitle = true,
  }) : assert(infoBar != null || confirm != null && alert != null);

  final String Function(ServerText) label;
  final String? current;
  final ServerAction button;
  final ServerPanel panel;
  final Color secondary;
  final Color foreground;
  final bool showTitle;
  final Future<String?> Function() custom;
  final Future<bool> Function(String, String)? confirm;
  final Future<void> Function(String, String)? alert;
  final ServerInfoPanel? infoBar;
  final Future<ServerText?> Function(String) commit;

  @override
  State<ServerPicker> createState() => _ServerPickerState();
}

class _ServerPickerState extends State<ServerPicker> with WidgetsBindingObserver {
  final _barKey = GlobalKey();
  Completer<bool>? _decision;
  (String, String)? _notice;
  final _scroll = ScrollController();
  final _details = <String, AddressFamilyCheck>{};
  late Future<ServerComparison> _pending;
  late ServerProbe _probe;
  ServerComparison? _result;
  String? _choosing;
  bool _measuringDetails = false;
  bool _open = false;
  bool _limited = false;
  bool _copied = false;
  bool _active = true;
  bool _reading = false;
  Timer? _timer;
  Timer? _copyTimer;
  int? _network;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkNetwork());
    _timer = Timer.periodic(const Duration(seconds: 6), (_) => _checkNetwork());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _active = state == AppLifecycleState.resumed;
    if (_active) unawaited(_checkNetwork());
  }

  Future<void> _checkNetwork() async {
    if (_reading ||
        !_active ||
        _choosing != null ||
        !mounted ||
        ModalRoute.of(context)?.isCurrent == false)
      return;
    _reading = true;
    try {
      final interfaces = await NetworkInterface.list();
      final routes = [
        for (final i in interfaces)
          for (final a in i.addresses) Object.hash(i.index, a.address),
      ];
      if (!mounted || _choosing != null) return;
      final marker = Object.hashAllUnordered(routes);
      final changed = _network != null && marker != _network;
      _network = marker;
      if (changed) _refresh();
    } catch (_) {
    } finally {
      _reading = false;
    }
  }

  final _edges = <String, EdgeMetrics>{};

  Future<void> _measureEdge(ServerProbe probe, String origin) async {
    final metrics = await probe.measureEdge(origin);
    if (!mounted || probe != _probe) return;
    setState(() => _edges[origin] = metrics);
  }

  void _start() {
    final probe = _probe = ServerProbe();
    _result = null;
    _notice = null;
    _details.clear();
    _measuringDetails = false;
    _edges.clear();
    for (final origin in OfficialServers.endpoints) {
      unawaited(_measureEdge(probe, origin));
    }
    _pending = probe.compare().catchError(
      (Object _) => const ServerComparison(
        ServerHealth(origin: OfficialServers.optimized, failure: ServerFailure.network),
        ServerHealth(origin: OfficialServers.international, failure: ServerFailure.network),
        [],
      ),
    );
    _pending.then((value) {
      if (!mounted || probe != _probe) return;
      setState(() {
        _result = value.withLimit(_limited);
        if (widget.infoBar != null && _choosing == null) {
          final failed = [value.optimized, value.international]
              .where(
                (route) =>
                    !route.available &&
                    (route.unsafe ||
                        route.failure == ServerFailure.redirect ||
                        route.origin == widget.current),
              )
              .firstOrNull;
          if (failed != null) {
            _notice = (_reason(failed.failure), _help(failed, value));
          } else if (!value.optimized.available && !value.international.available) {
            _notice = (t(ServerText.warnUnavailable), t(ServerText.offline));
          }
        }
      });
      if (_open) _measureDetails();
    });
  }

  void _refresh() {
    if (_choosing != null) return;
    _probe.close();
    setState(_start);
  }

  void _measureDetails() {
    if (_result == null || _measuringDetails || _details.isNotEmpty) return;
    _measuringDetails = true;
    final probe = _probe;
    for (final origin in OfficialServers.endpoints) {
      for (final family in [InternetAddressType.IPv4, InternetAddressType.IPv6]) {
        probe.details(origin, family).then((check) {
          if (!mounted || probe != _probe) return;
          setState(() {
            _details['$origin/${family.name}'] = check;
            if (_details.length == 4) _measuringDetails = false;
          });
        });
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _copyTimer?.cancel();
    _probe.close();
    if (_decision?.isCompleted == false) _decision!.complete(false);
    _scroll.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  String t(ServerText name) => widget.label(name);

  void _resolve(bool proceed) {
    if (_decision?.isCompleted == false) _decision!.complete(proceed);
    if (mounted) setState(() => _notice = null);
  }

  Future<bool> _present(String title, String body, {bool confirm = false}) async {
    if (widget.infoBar == null) {
      if (confirm) return widget.confirm!(title, body);
      await widget.alert!(title, body);
      return false;
    }
    final pending = confirm ? Completer<bool>() : null;
    setState(() {
      _decision = pending;
      _notice = (title, body);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = _barKey.currentContext;
      if (context != null && mounted) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 180),
          alignment: .65,
        );
      }
    });
    if (pending == null) return false;
    try {
      return await pending.future;
    } finally {
      _decision = null;
    }
  }

  Future<bool> _allowSelection(String server, ServerComparison result) async {
    final selected = server == OfficialServers.optimized ? result.optimized : result.international;
    if (!selected.available) {
      return _present(_reason(selected.failure), _help(selected, result), confirm: true);
    }
    final advice = result.advice(server);
    if (advice == null) return true;
    final (title, body) = switch (advice) {
      ServerAdvice.international => (ServerText.warnIntl, ServerText.warnIntlBody),
      ServerAdvice.proxy => (ServerText.warnProxy, ServerText.warnProxyBody),
      ServerAdvice.restricted => (ServerText.restricted, ServerText.restrictedBody),
      ServerAdvice.slow => (ServerText.warnSlow, ServerText.warnSlowBody),
      ServerAdvice.unavailable => (ServerText.warnUnavailable, ServerText.warnUnavailableBody),
    };
    return _present(t(title), t(body), confirm: true);
  }

  Future<void> _choose(String? address) async {
    if (_choosing != null) return;
    setState(() {
      _choosing = address ?? '';
      _notice = null;
    });
    try {
      final value = address ?? await widget.custom();
      if (!mounted || value == null) return;
      final server = OfficialServers.official(value) ?? value;
      if (OfficialServers.isOfficial(server) && server != widget.current) {
        final result = _result ?? (await _pending).withLimit(_limited);
        if (!mounted) return;
        final allowed = await _allowSelection(server, result);
        if (!mounted || !allowed) return;
      }
      if (!OfficialServers.isOfficial(server)) {
        final warning = server.startsWith('http://') ? ServerText.httpWarning : ServerText.privateWarning;
        if (!await _present(t(ServerText.customTitle), '$server\n${t(warning)}', confirm: true) || !mounted) return;
        try {
          await ServerTrust.check(server, enrolling: true);
        } catch (_) {
          if (mounted) await _present(t(ServerText.verify), t(ServerText.identityError));
          return;
        }
        if (!mounted) return;
      }
      final error = await widget.commit(server);
      if (mounted && error != null) await _present(t(ServerText.change), t(error));
    } catch (_) {
      if (mounted) await _present(t(ServerText.change), t(ServerText.saveError));
    } finally {
      if (mounted) setState(() => _choosing = null);
    }
  }

  String _region(NetworkRegion value) => t(switch (value) {
    NetworkRegion.mainland => ServerText.mainland,
    NetworkRegion.hongKongMacau => ServerText.hongKongMacau,
    NetworkRegion.taiwan => ServerText.taiwan,
    NetworkRegion.other => ServerText.other,
    NetworkRegion.unknown => ServerText.unknown,
  });

  String _reason(ServerFailure? value) => t(switch (value) {
    ServerFailure.dns => ServerText.dns,
    ServerFailure.timeout => ServerText.timeout,
    ServerFailure.tls => ServerText.tls,
    ServerFailure.cert => ServerText.cert,
    ServerFailure.hostMismatch => ServerText.hostMismatch,
    ServerFailure.redirect => ServerText.redirect,
    ServerFailure.denied => ServerText.denied,
    ServerFailure.service => ServerText.service,
    ServerFailure.verify => ServerText.verify,
    ServerFailure.invalid => ServerText.invalid,
    _ => ServerText.network,
  });

  String _help(ServerHealth route, ServerComparison result) {
    final hint = switch (route.failure) {
      ServerFailure.cert => ServerText.certHelp,
      ServerFailure.hostMismatch => ServerText.mismatchHelp,
      ServerFailure.redirect => ServerText.portalHelp,
      ServerFailure.tls || ServerFailure.verify => ServerText.unsafe,
      _ =>
        !result.optimized.available && !result.international.available
            ? ServerText.offline
            : ServerText.warnUnavailableBody,
    };
    return '${Uri.parse(route.origin).host} - ${t(hint)}';
  }

  String _timing(int? value) => value == null ? '-' : '$value ${t(ServerText.ms)}';
  String _health(ServerHealth? value) => value == null
      ? t(ServerText.checkingShort)
      : value.available
      ? _timing(value.latency)
      : _reason(value.failure);

  List<(ServerText, String)> _measurements(String origin, ServerHealth? health) {
    final edge = _edges[origin];
    String metric(int? value, {bool icmp = false}) => edge == null
        ? t(ServerText.checkingShort)
        : value == null
        ? t(icmp && edge.echoAttempted ? ServerText.pingNoReply : ServerText.metricUnavailable)
        : _timing(value);
    return [
      if (edge?.source == EdgeSource.indirect)
        (ServerText.edgeIndirect, '')
      else if (edge?.source == EdgeSource.unverified)
        (ServerText.edgeUnverified, '')
      else ...[
        (ServerText.tcpPing, metric(edge?.tcpMs)),
        (ServerText.ping, metric(edge?.pingMs, icmp: true)),
        (
          edge?.source == EdgeSource.candidate ? ServerText.edgeCandidate : ServerText.edgeRegion,
          edge == null ? t(ServerText.checkingShort) : edge.region ?? t(ServerText.unknown),
        ),
      ],
      (ServerText.response, _health(health)),
    ];
  }

  List<String> _report(ServerComparison result) {
    return [
      '${t(ServerText.local)}  ${_region(result.local)}',
      for (final route in [result.optimized, result.international]) ...[
        Uri.parse(route.origin).host,
        '${t(ServerText.gateway)}  ${_region(route.region)}',
        '${t(ServerText.samples)}  ${route.samples.length}/3  -  ${t(ServerText.first)}  ${_timing(route.samples.firstOrNull)}',
        for (final (name, value) in _measurements(route.origin, route)) value.isEmpty ? t(name) : '${t(name)}  $value',
        for (final family in [InternetAddressType.IPv4, InternetAddressType.IPv6])
          _familyReport(route.origin, family),
      ],
      for (final endpoint in OfficialServers.endpoints)
        if (_splitFamilies(endpoint))
          '${Uri.parse(endpoint).host}  ${t(ServerText.regionMismatch)}',
      if (result.split) t(ServerText.split),
      if (result.routedAbroad) t(ServerText.warnProxyBody),
    ];
  }

  bool _splitFamilies(String origin) {
    final v4 = _details['$origin/${InternetAddressType.IPv4.name}']?.region;
    final v6 = _details['$origin/${InternetAddressType.IPv6.name}']?.region;
    return v4 != null &&
        v6 != null &&
        v4 != NetworkRegion.unknown &&
        v6 != NetworkRegion.unknown &&
        v4 != v6;
  }

  String _familyReport(String origin, InternetAddressType family) {
    final value = _details['$origin/${family.name}'];
    final prefix = family == InternetAddressType.IPv4 ? 'IPv4' : 'IPv6';
    if (value == null) return '$prefix  ${t(ServerText.checkingShort)}';
    if (value.failure != null) return '$prefix  ${_reason(value.failure)}';
    return '$prefix  ${_region(value.region)}  -  DNS ${_timing(value.dnsMs)}'
        '  -  TCP ${_timing(value.tcpMs)}  -  TLS ${_timing(value.tlsMs)}';
  }

  Future<void> _copy({bool domainOnly = false}) async {
    if (_result == null) return;
    try {
      await Clipboard.setData(
        ClipboardData(
          text: domainOnly
              ? Uri.parse(OfficialServers.optimized).host
              : _report(_result!).join('\n'),
        ),
      );
      if (!mounted) return;
      setState(() => _copied = true);
      _copyTimer?.cancel();
      _copyTimer = Timer(const Duration(seconds: 2), () {
        if (mounted) setState(() => _copied = false);
      });
    } catch (_) {}
  }

  TextStyle _style(double size, {Color? color, FontWeight weight = FontWeight.w400}) => TextStyle(
    fontSize: size,
    color: color ?? widget.foreground,
    fontWeight: weight,
    height: 1.35,
  );

  Widget _card(String server, bool wide) {
    final primary = server == OfficialServers.optimized;
    final active = server == widget.current;
    final quality = primary ? _result?.optimized : _result?.international;
    final preferred = _result?.recommended?.origin == server;
    return widget.panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            t(primary ? ServerText.optimized : ServerText.international),
            style: _style(20, weight: FontWeight.w600),
          ),
          const SizedBox(height: 3),
          Text(Uri.parse(server).host, style: _style(13, color: widget.secondary)),
          const SizedBox(height: 12),
          Text(
            t(primary ? ServerText.optimizedDetail : ServerText.internationalDetail),
            style: _style(14, color: widget.secondary),
          ),
          if (wide) const Spacer(),
          const SizedBox(height: 14),
          Container(
            height: 1,
            color: widget.secondary.withValues(alpha: .16),
          ),
          const SizedBox(height: 6),
          for (final (name, value) in _measurements(server, quality))
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Wrap(
                spacing: 8,
                runSpacing: 2,
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Text(t(name), style: _style(13, color: widget.secondary)),
                  if (value.isNotEmpty)
                    Text(value, style: _style(14, weight: FontWeight.w600), textAlign: TextAlign.end),
                ],
              ),
            ),
          const SizedBox(height: 15),
          widget.button(
            t(
              active
                  ? ServerText.current
                  : _choosing == server && _decision == null
                  ? ServerText.checkingShort
                  : ServerText.select,
            ),
            _choosing == null && !active ? () => _choose(server) : null,
            primary: preferred,
          ),
        ],
      ),
    );
  }

  Widget _diagnostics(ServerComparison result) {
    final lines = _report(result);
    return widget.panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final line in lines)
            Padding(
              padding: EdgeInsets.only(top: line.startsWith('api.') ? 14 : 3, bottom: 3),
              child: Text(
                line,
                style: line.startsWith('api.')
                    ? _style(15, weight: FontWeight.w600)
                    : _style(13, color: widget.secondary),
              ),
            ),
          const SizedBox(height: 16),
          if (result.routedAbroad) ...[
            widget.button(t(ServerText.rules), () => _copy(domainOnly: true), primary: false),
            const SizedBox(height: 10),
          ],
          Semantics(
            toggled: _limited,
            child: widget.button(
              _limited ? '${t(ServerText.limited)}  ✓' : t(ServerText.limited),
              _choosing == null
                  ? () => setState(() {
                      _limited = !_limited;
                      _result = result.withLimit(_limited);
                    })
                  : null,
              primary: _limited,
            ),
          ),
          const SizedBox(height: 10),
          widget.button(
            t(_copied ? ServerText.copied : ServerText.copy),
            _details.length == 4 ? _copy : null,
            primary: false,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;
    final notice = _notice;
    final custom = widget.current != null && !OfficialServers.isOfficial(widget.current);
    return LayoutBuilder(
      builder: (context, bounds) {
        final wide = bounds.maxWidth >= 680 && MediaQuery.textScalerOf(context).scale(14) < 21;
        final horizontal = wide ? 32.0 : 18.0;
        return SingleChildScrollView(
          controller: _scroll,
          padding: EdgeInsets.fromLTRB(horizontal, widget.showTitle ? 25 : 14, horizontal, 30),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: wide ? 800 : 480),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.showTitle) ...[
                    Text(t(ServerText.title), style: _style(27, weight: FontWeight.w700)),
                    const SizedBox(height: 8),
                  ],
                  Text(t(ServerText.subtitle), style: _style(14, color: widget.secondary)),
                  const SizedBox(height: 18),
                  if (wide)
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: _card(OfficialServers.optimized, true)),
                          const SizedBox(width: 16),
                          Expanded(child: _card(OfficialServers.international, true)),
                        ],
                      ),
                    )
                  else ...[
                    _card(OfficialServers.optimized, false),
                    const SizedBox(height: 14),
                    _card(OfficialServers.international, false),
                  ],
                  if (notice != null)
                    Padding(
                      key: _barKey,
                      padding: const EdgeInsets.only(top: 16),
                      child: widget.infoBar!(
                        notice.$1,
                        notice.$2,
                        () => _resolve(false),
                        _decision == null ? null : () => _resolve(true),
                      ),
                    ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 9,
                    runSpacing: 9,
                    alignment: WrapAlignment.center,
                    children: [
                      widget.button(
                        t(ServerText.retry),
                        result == null || _choosing != null ? null : _refresh,
                        primary: false,
                      ),
                      widget.button(t(_open ? ServerText.hide : ServerText.details), () {
                        setState(() => _open = !_open);
                        if (_open) _measureDetails();
                      }, primary: false),
                      widget.button(
                        t(ServerText.custom),
                        _choosing == null ? () => _choose(null) : null,
                        primary: false,
                      ),
                    ],
                  ),
                  if (custom)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        widget.current!,
                        textAlign: TextAlign.center,
                        style: _style(13, color: widget.secondary),
                      ),
                    ),
                  if (result == null) ...[
                    const SizedBox(height: 12),
                    Text(
                      t(ServerText.checking),
                      textAlign: TextAlign.center,
                      style: _style(13, color: widget.secondary),
                    ),
                  ],
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    alignment: Alignment.topCenter,
                    child: _open && result != null
                        ? Padding(
                            padding: const EdgeInsets.only(top: 14),
                            child: _diagnostics(result),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
