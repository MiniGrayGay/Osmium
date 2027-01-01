import 'dart:async';
import 'dart:math';

import 'diagnostic_report.dart';
import 'relay_probe.dart';

class RelayDiagnosticChannel {
  RelayDiagnosticChannel({
    required this.socket,
    required this.authenticated,
    required this.send,
    required this.caps,
  });

  final Object? Function() socket;
  final bool Function() authenticated;
  final bool Function(Map<String, dynamic>) send;
  final List<String> caps;
  final _requests = <String, Completer<Map<String, dynamic>>>{};

  void receive(Map<String, dynamic> reply) {
    final request = _requests.remove(reply['requestId']);
    request?.complete(reply);
  }

  Future<Map<String, dynamic>> page(
    Object connection,
    String scope,
    int offset,
    Future<void> cancelled,
  ) async {
    if (!identical(socket(), connection)) throw StateError('Disconnected');
    final random = Random.secure();
    final id = List.generate(16, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
    final request = Completer<Map<String, dynamic>>();
    _requests[id] = request;
    try {
      if (!send({
        'type': 'relay_diagnostics_request',
        'requestId': id,
        'scope': scope,
        'offset': offset,
        'transportCaps': caps,
      })) {
        throw StateError('Signaling unavailable');
      }
      final reply = await Future.any([
        request.future,
        cancelled.then<Map<String, dynamic>>((_) => throw StateError('Cancelled')),
      ]).timeout(const Duration(seconds: 6));
      if (!identical(socket(), connection) || reply['scope'] != scope || reply['offset'] != offset) {
        throw const FormatException();
      }
      return reply;
    } finally {
      _requests.remove(id);
    }
  }
}

class RelayDiagnostics {
  final _scope = RelayProbeScope();
  final _cancel = Completer<void>();

  void close() {
    if (!_cancel.isCompleted) _cancel.complete();
    _scope.close();
  }

  Future<DiagnosticReport> run(
    RelayDiagnosticChannel directory,
    bool all,
    void Function(RelayDiagnosticResult) report,
  ) async {
    final socket = directory.socket();
    final scope = all ? 'all' : 'candidates';
    final context = 'Registered signaling channel, scope=$scope.\n';
    DiagnosticReport fail(String key, String message) =>
        DiagnosticReport(NetworkVerdict.failed, key, context + message);
    if (socket == null) return fail('Disconnected', 'Signaling is not connected.');
    if (all && !directory.authenticated()) return fail('Login', 'Sign in to request the global relay list.');
    final seen = <String>{};
    var offset = 0, passed = 0, partial = 0, skipped = 0;
    try {
      while (!_scope.closed) {
        final page = await directory.page(socket, scope, offset, _cancel.future);
        if (page['status'] == 'busy') return fail('Busy', 'The server rate limit was reached.');
        if (page['status'] == 'login') return fail('Login', 'Account authentication is required.');
        if (page['status'] != 'ok') return fail('NoReport', 'The relay directory is unavailable.');
        final nodes = page['nodes'];
        final next = page['next'];
        if (nodes is! List ||
            nodes.length > (all ? 24 : 3) ||
            next != null && (!all || nodes.length != 24 || next != offset + 24 || offset >= 24 * 255)) {
          throw const FormatException();
        }
        final pending = <(RelayDiagnosticResult, Map<String, dynamic>)>[];
        for (final node in nodes) {
          if (node is! Map<String, dynamic>) throw const FormatException();
          final name = (node['name'] as String).trim();
          final region = (node['region'] as String).trim();
          if (name.isEmpty ||
              name.length > 96 ||
              region.length > 200 ||
              RegExp(r'[\x00-\x1f\x7f-\x9f\u202a-\u202e\u2066-\u2069]').hasMatch(name + region)) {
            throw const FormatException();
          }
          final index = seen.length;
          if (!seen.add(name.toLowerCase())) continue;
          final candidate = node['candidate'] as bool;
          final key = switch (node['status']) {
            'online' => 'Running',
            'offline' => 'NodeOffline',
            'paused' => 'Paused',
            'unavailable' => 'Ineligible',
            _ => throw const FormatException(),
          };
          final active = key == 'Running';
          final prefix = 'Relay ${index + 1}, candidate=$candidate.\n';
          final item = RelayDiagnosticResult(
            index,
            name,
            region,
            candidate,
            DiagnosticReport(
              active ? NetworkVerdict.running : NetworkVerdict.skipped,
              key,
              prefix + (active ? 'Waiting for HTTPS probe.' : 'Server state: $key. No connection attempted.'),
            ),
            expected: offset + nodes.length + (next == null ? 0 : 24),
          );
          report(item);
          if (active) {
            pending.add((item, node));
          } else {
            skipped++;
          }
        }

        var cursor = 0;
        Future<void> measure() async {
          while (!_scope.closed && cursor < pending.length) {
            if (!identical(socket, directory.socket()) || all && !directory.authenticated()) {
              throw StateError('The signaling channel changed.');
            }
            final (item, node) = pending[cursor++];
            final details = List.filled(2, 'Invalid relay endpoint.');
            var values = <int>[];
            try {
              values = await measureRelayPath(
                node,
                const Duration(milliseconds: 3500),
                scope: _scope,
                details: details,
              );
            } catch (_) {
              details.fillRange(0, 2, 'Relay probe could not start.');
            }
            if (_scope.closed) return;
            final ok = values.where((value) => value > 0).toList();
            if (ok.length == 2) passed++;
            if (ok.length == 1) partial++;
            final latency = ok.isEmpty ? null : (ok.reduce((a, b) => a + b) / ok.length).round();
            final log =
                'Relay ${item.index + 1}, candidate=${item.candidate}.\n'
                'HEAD /relay-ping\n1. ${details[0]}\n2. ${details[1]}';
            final verdict = switch (ok.length) {
              2 => NetworkVerdict.passed,
              1 => NetworkVerdict.partial,
              _ => NetworkVerdict.failed,
            };
            report(
              RelayDiagnosticResult(
                item.index,
                item.name,
                item.region,
                item.candidate,
                DiagnosticReport(verdict, latency == null ? 'Failed' : 'Latency', log, value: latency),
                expected: item.expected,
              ),
            );
          }
        }

        await Future.wait(List.generate(min(4, pending.length), (_) => measure()));
        if (next == null) break;
        offset += nodes.length;
      }
    } on TimeoutException {
      return fail('Timeout', 'The server did not answer the diagnostic request within 6 s.');
    } catch (_) {
      return fail('NoReport', 'The relay list was incomplete or the signaling channel changed.');
    }
    final tested = seen.length - skipped;
    final reachable = passed + partial;
    final summary =
        '${context}Listed=${seen.length}, tested=$tested, verified=$passed, intermittent=$partial, '
        'failed=${tested - reachable}, skipped=$skipped. No routing data submitted.';
    if (tested == 0) return DiagnosticReport(NetworkVerdict.skipped, 'NoNodes', summary);
    final verdict = passed == tested
        ? NetworkVerdict.passed
        : reachable > 0
        ? NetworkVerdict.partial
        : NetworkVerdict.failed;
    return DiagnosticReport(verdict, 'Reachable', summary, value: reachable, total: tested);
  }
}
