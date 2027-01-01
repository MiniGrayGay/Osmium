part of '../server_probe.dart';

extension _EdgeDns on ServerProbe {
  Future<InternetAddress> _resolveEdgeCandidate(Uri uri) async {
    final answers = await Future.wait([
      for (final resolver in const ['dns.alidns.com', 'doh.pub'])
        _queryEdgeAddresses(resolver, uri.host),
    ]);
    if (_closed) throw ServerFailure.network;
    final votes = <InternetAddress, int>{};
    for (final answer in answers) {
      for (final ip in answer) {
        votes[ip] = (votes[ip] ?? 0) + 1;
      }
    }
    if (votes.isEmpty) throw ServerFailure.dns;
    final ordered = [
      for (final count in [2, 1])
        for (final entry in votes.entries)
          if (entry.value == count) entry.key,
    ];
    final winner = Completer<InternetAddress>();
    var pending = min(ordered.length, 2);
    Future<void> verify(InternetAddress candidate) async {
      try {
        final peer = await _verifyEdge(uri, candidate: candidate);
        if (!winner.isCompleted) winner.complete(peer);
      } catch (error) {
        if (--pending == 0 && !winner.isCompleted) winner.completeError(ServerProbe._failure(error));
      }
    }

    for (final candidate in ordered.take(2)) {
      unawaited(verify(candidate));
    }
    return winner.future;
  }

  Future<Set<InternetAddress>> _queryEdgeAddresses(String resolver, String host) async {
    try {
      final uri = Uri.https(resolver, '/resolve', {'name': host, 'type': 'A'});
      final response = await _withClient(
        (client) => ServerProbe._json(client, uri, limit: 8192),
        limit: const Duration(milliseconds: 1600),
      );
      return _parseEdgeAddresses(response, host);
    } catch (_) {
      return {};
    }
  }

  static Set<InternetAddress> _parseEdgeAddresses(Map<String, dynamic> json, String host) {
    String name(Object? value) => value is String ? value.toLowerCase().replaceFirst(RegExp(r'\.$'), '') : '';
    bool matches(Object? record, int type) => record is Map && record['type'] == type && name(record['name']) == host;
    final question = json['Question'];
    final answers = json['Answer'];
    if (json['Status'] != 0 || json['TC'] == true ||
        !matches(question is List && question.length == 1 ? question.first : question, 1) ||
        answers is! List || answers.length > 48) {
      return {};
    }

    final seen = <String>{};
    while (seen.length < 8 && seen.add(host)) {
      final aliases = {for (final r in answers) if (matches(r, 5)) name(r['data'])};
      if (aliases.isEmpty) {
        final result = <InternetAddress>{};
        for (final r in answers) {
          if (!matches(r, 1) || r['data'] is! String) continue;
          final ip = InternetAddress.tryParse(r['data']);
          if (ip != null && ip.address == r['data'] && RouteIpv4Resolver.isPublic(ip)) result.add(ip);
        }
        return result;
      }
      if (aliases.length != 1 || !RegExp(r'^[a-z0-9.-]{1,253}$').hasMatch(aliases.single)) break;
      host = aliases.single;
    }
    return {};
  }
}
