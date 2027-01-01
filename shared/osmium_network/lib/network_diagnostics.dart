import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import 'diagnostic_report.dart';
import 'official_servers.dart';
import 'server_probe.dart';

class NetworkDiagnostics {
  final ServerProbe _probe = ServerProbe();
  final _clock = Stopwatch();
  static const _mobile = MethodChannel('com.osmium.mobile/native');
  static const _mac = MethodChannel('com.osmium.mac/native');
  bool _closed = false;
  late void Function(NetworkCheck, DiagnosticReport) _onResult;

  void close() {
    _closed = true;
    _probe.close();
  }

  void _publish(
    NetworkCheck check,
    NetworkVerdict verdict,
    String key,
    String log, {
    int? value,
    int? total,
    EdgeMetrics? edge,
  }) {
    if (_closed) return;
    _onResult(
      check,
      DiagnosticReport(
        verdict,
        key,
        '[+${_clock.elapsedMilliseconds} ms] ${check.name}\n$log',
        value: value,
        total: total,
        edge: edge,
      ),
    );
  }

  Future<void> run(void Function(NetworkCheck, DiagnosticReport) onResult) async {
    _onResult = onResult;
    _clock.start();
    await Future.wait([_device(), _dns(), _routes(), _services()]);
  }

  Future<Set<String>> _transports() async {
    try {
      if (Platform.operatingSystem == 'ohos') {
        final type = await _mobile
            .invokeMethod<String>('getNetworkTransport')
            .timeout(const Duration(seconds: 2));
        return {type ?? 'unknown'};
      }
      final types = await Connectivity().checkConnectivity().timeout(const Duration(seconds: 2));
      if (types.isNotEmpty) return types.map((value) => value.name).toSet();
    } catch (_) {}
    try {
      final interfaces = await NetworkInterface.list().timeout(const Duration(seconds: 2));
      return {interfaces.isEmpty ? 'none' : 'other'};
    } catch (_) {
      return {'unknown'};
    }
  }

  Future<Map<String, dynamic>> _radio(Set<String> types) async {
    try {
      if (Platform.isAndroid || Platform.isMacOS && types.contains('wifi')) {
        final channel = Platform.isAndroid ? _mobile : _mac;
        return await channel
                .invokeMapMethod<String, dynamic>('getNetworkDiagnostics')
                .timeout(const Duration(seconds: 2)) ??
            {};
      }
      if (Platform.isLinux && types.contains('wifi')) {
        final data = await File('/proc/net/wireless').readAsLines().timeout(const Duration(seconds: 1));
        for (final row in data.skip(2)) {
          final columns = row.trim().split(RegExp(r'\s+'));
          if (columns.length < 4) continue;
          final rssi = double.tryParse(columns[3])?.round();
          if (rssi != null && rssi >= -126 && rssi < 0) return {'rssi': rssi};
        }
      }
    } catch (_) {}
    return {};
  }

  Future<void> _device() async {
    final types = await _transports();
    if (_closed) return;
    final info = await _radio(types);
    final active = types.difference({'none', 'unknown'}).isNotEmpty;
    final unknown = !active && types.contains('unknown');
    final blocked = info['internet'] == false;
    final portal = info['portal'] == true;
    final access = blocked
        ? 'Denied'
        : portal
        ? 'Portal'
        : active
        ? 'Connected'
        : unknown
        ? 'Unknown'
        : 'Offline';
    final transport = types
        .map(
          (t) =>
              const {
                'wifi',
                'ethernet',
                'mobile',
                'bluetooth',
                'satellite',
                'vpn',
                'none',
                'other',
              }.contains(t)
              ? t
              : 'unknown',
        )
        .join(', ');
    final log = [
      'Network interface: $transport.',
      if (info['internet'] is bool) 'Internet permission: ${blocked ? "denied" : "granted"}.',
      if (info['validated'] is bool) 'Internet validated by OS: ${info['validated']}.',
      if (portal) 'A sign-in page may be required.',
    ];
    _publish(
      NetworkCheck.access,
      blocked
          ? NetworkVerdict.failed
          : portal
          ? NetworkVerdict.partial
          : unknown
          ? NetworkVerdict.skipped
          : active
          ? NetworkVerdict.passed
          : NetworkVerdict.failed,
      access,
      log.join('\n'),
    );

    final rssi = info['rssi'];
    final level = info['bars'];
    if (rssi is int && rssi >= -126 && rssi < 0) {
      _publish(
        NetworkCheck.signal,
        rssi <= -80 ? NetworkVerdict.partial : NetworkVerdict.passed,
        'Dbm',
        'Wi-Fi signal: $rssi dBm (OS report).',
        value: rssi,
      );
    } else if (level is int && level >= 0 && level <= 4) {
      _publish(
        NetworkCheck.signal,
        level <= 1 ? NetworkVerdict.partial : NetworkVerdict.passed,
        'Bars',
        'Cellular signal: $level/4 bars (OS report).',
        value: level,
        total: 4,
      );
    } else {
      _publish(
        NetworkCheck.signal,
        NetworkVerdict.skipped,
        types.contains('ethernet') ? 'Wired' : 'Unknown',
        'Transport: $transport. No radio measurement supplied by the operating system.',
      );
    }
  }

  Future<void> _dns() async {
    Future<(bool, String)> resolve(String origin) async {
      final host = Uri.parse(origin).host;
      final timer = Stopwatch()..start();
      try {
        final addresses = await InternetAddress.lookup(host).timeout(const Duration(seconds: 5));
        final ipv4 = addresses.where((a) => a.type == InternetAddressType.IPv4).length;
        final ipv6 = addresses.where((a) => a.type == InternetAddressType.IPv6).length;
        return (
          ipv4 + ipv6 > 0,
          '$host - system resolver: IPv4=$ipv4, IPv6=$ipv6 in ${timer.elapsedMilliseconds} ms.',
        );
      } catch (error) {
        return (
          false,
          '$host - system resolver: ${error is TimeoutException ? "timed out" : "failed"} in ${timer.elapsedMilliseconds} ms.',
        );
      }
    }

    final results = await Future.wait(OfficialServers.endpoints.map(resolve));
    final (verdict, key) = _combined(results.where((result) => result.$1).length);
    _publish(NetworkCheck.dns, verdict, key, results.map((r) => r.$2).join('\n'));
  }

  (NetworkVerdict, String) _combined(int passed) => switch (passed) {
    2 => (NetworkVerdict.passed, 'Passed'),
    1 => (NetworkVerdict.partial, 'Partial'),
    _ => (NetworkVerdict.failed, 'Failed'),
  };

  Future<void> _services() async {
    final pending = OfficialServers.endpoints.toSet();
    final checker = InternetConnection.createInstance(
      useDefaultOptions: false,
      enableStrictCheck: true,
      customCheckOptions: [
        for (final origin in OfficialServers.endpoints) InternetCheckOption(uri: Uri.parse('$origin/health')),
      ],
      customConnectivityCheck: (option) async {
        final origin = option.uri.origin;
        final sample = await _probe.checkHealth(origin);
        final available = sample.available;
        final key = sample.certificate
            ? 'Certificate'
            : switch (available) {
                null => 'NoReport',
                true => 'Available',
                false => 'Unavailable',
              };
        final state = switch (available) {
          null => 'not received',
          true => 'available',
          false => 'unavailable',
        };
        _publish(
          origin == OfficialServers.optimized
              ? NetworkCheck.mainlandHealth
              : NetworkCheck.internationalHealth,
          available == true ? NetworkVerdict.passed : NetworkVerdict.failed,
          key,
          'GET ${option.uri}\n${sample.description}\nServer report: $state.',
        );
        pending.remove(origin);
        return InternetCheckResult(option: option, isSuccess: available == true);
      },
    );
    try {
      if (!await checker.hasInternetAccess) {
        for (final origin in pending) {
          _publish(
            origin == OfficialServers.optimized
                ? NetworkCheck.mainlandHealth
                : NetworkCheck.internationalHealth,
            NetworkVerdict.failed,
            'NoReport',
            'GET $origin/health\nNo server report received.',
          );
        }
      }
    } finally {
      await checker.dispose();
    }
  }

  Future<void> _routes() async {
    final notes = <String, String>{};
    var verified = 0;
    var certificate = false;
    await Future.wait(
      OfficialServers.endpoints.map((origin) async {
        final (measurements, edge) = await (
          _probe.measureRoute(origin),
          _probe.measureEdge(origin),
        ).wait;
        final times = measurements.where((s) => s.failure == null).map((s) => s.elapsed).toList()..sort();
        final failures = measurements.where((s) => s.failure != null).toList();
        final cert = failures.any((s) => s.certificate);
        if (cert) certificate = true;
        if (times.isNotEmpty && !cert && !failures.any((s) => s.failure == ServerFailure.verify)) verified++;
        notes[origin] = [
          origin,
          'TLS certificate, hostname, origin and challenge: ${times.length}/${measurements.length} verified.',
          if (failures.isNotEmpty) 'Last error: ${failures.last.description}.',
        ].join('\n');
        final latency = switch (times.length) {
          0 => null,
          2 => (times.first + times.last) ~/ 2,
          _ => times[times.length ~/ 2],
        };
        final log = [
          'GET $origin/api/network/region - HTTPS, no cache, unique challenge per request',
          for (final (i, sample) in measurements.indexed) 'Request ${i + 1}: ${sample.description}',
          if (latency != null)
            'Responses: ${times.length}/3, median: $latency ms, range: ${times.first}-${times.last} ms.',
          edge.description,
        ];
        _publish(
          origin == OfficialServers.optimized
              ? NetworkCheck.mainlandLatency
              : NetworkCheck.internationalLatency,
          cert || latency == null
              ? NetworkVerdict.failed
              : times.length == 3
              ? NetworkVerdict.passed
              : NetworkVerdict.partial,
          cert
              ? 'Certificate'
              : latency == null
              ? 'Failed'
              : 'Latency',
          log.join('\n'),
          value: latency,
          edge: edge,
        );
      }),
    );
    final (verdict, label) = _combined(verified);
    _publish(
      NetworkCheck.security,
      certificate ? NetworkVerdict.failed : verdict,
      certificate ? 'Certificate' : label,
      OfficialServers.endpoints.map((origin) => notes[origin]).join('\n'),
    );
  }
}
