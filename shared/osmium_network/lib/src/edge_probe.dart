part of '../server_probe.dart';

enum EdgeSource { connected, candidate, indirect, unverified }

class EdgeMetrics {
  const EdgeMetrics({
    this.tcp = const [],
    this.icmp = const [],
    this.region,
    this.locations = 0,
    this.source = EdgeSource.connected,
    this.failure,
    this.echoAttempted = false,
  });

  final List<int> tcp;
  final List<int> icmp;
  final String? region;
  final int locations;
  final EdgeSource source;
  final ServerFailure? failure;
  final bool echoAttempted;

  int? get tcpMs => _median(tcp);
  int? get pingMs => _median(icmp);

  static int? _median(List<int> values) {
    if (values.isEmpty) return null;
    if (values.length == 2) return (values.first + values.last + 1) ~/ 2;
    return (values.toList()..sort())[values.length ~/ 2];
  }

  String get description {
    if (source == EdgeSource.indirect) return 'Proxy or private route. Only API latency was measured.';
    if (source == EdgeSource.unverified) return 'No verified public CDN endpoint (${failure?.name}).';
    final peer = source == EdgeSource.candidate
        ? 'Virtual address. Measurements use an HTTPS-verified public DNS candidate, not the original peer.'
        : 'Measurements use the connected HTTPS peer.';
    String times(List<int> values) => values.isEmpty ? 'unavailable' : '${values.join(', ')} ms';
    final echo = echoAttempted && icmp.isEmpty ? 'no reply' : times(icmp);
    return '$peer\nTCPing (443): ${times(tcp)}\nPing (ICMP echo): $echo\n'
        'CDN region: $locations matching address reports.';
  }
}

extension EdgeProbe on ServerProbe {
  static bool _publicPeer(InternetAddress address) {
    if (address.type == InternetAddressType.IPv4) return RouteIpv4Resolver.isPublic(address);
    final bytes = address.rawAddress;
    return address.type == InternetAddressType.IPv6 &&
        !address.address.contains('%') &&
        bytes.first & 0xe0 == 0x20 &&
        !(bytes[0] == 0x20 && bytes[1] == 1 && bytes[2] == 0x0d && bytes[3] == 0xb8) &&
        !(bytes[0] == 0x3f && bytes[1] == 0xff && bytes[2] <= 0x0f);
  }

  Future<EdgeMetrics> measureEdge(String origin) async {
    if (!OfficialServers.endpoints.contains(origin)) throw ArgumentError.value(origin);
    try {
      final uri = Uri.parse(origin);
      if (HttpClient.findProxyFromEnvironment(uri).trim().toUpperCase() != 'DIRECT') {
        return const EdgeMetrics(source: EdgeSource.indirect);
      }
      var address = await _verifyEdge(uri);
      var source = EdgeSource.connected;
      if (!_publicPeer(address)) {
        if (address.rawAddress case [198, 18 || 19, _, _]) {
          address = await _resolveEdgeCandidate(uri);
          source = EdgeSource.candidate;
        } else {
          return const EdgeMetrics(source: EdgeSource.indirect);
        }
      }
      const budget = 2700;
      final (tcp, icmp, location) = await (
        _collect(address, budget, icmp: false),
        _collect(address, budget, icmp: true),
        _locate(address, Duration(milliseconds: budget)),
      ).wait;
      return EdgeMetrics(
        tcp: tcp.samples,
        icmp: icmp.samples,
        echoAttempted: icmp.attempted,
        region: location.$1,
        locations: location.$2,
        source: source,
      );
    } catch (error) {
      return EdgeMetrics(source: EdgeSource.unverified, failure: ServerProbe._failure(error));
    }
  }

  Future<InternetAddress> _verifyEdge(Uri uri, {InternetAddress? candidate}) async {
    final nonce = List.generate(
      16,
      (_) => ServerProbe._random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    HttpConnectionInfo? peer;
    Future<Map<String, dynamic>> read(HttpClient client) => ServerProbe._json(
      client,
      uri.resolve('/api/network/ping?probe=$nonce'),
      onConnection: (value) => peer = value,
    );
    final json = candidate == null
        ? await _withClient(read)
        : await _withDirectClient(uri, read, address: candidate, limit: const Duration(seconds: 3));
    final data = json['data'];
    final connection = peer;
    if (_closed || json['ok'] != true || json['code'] != 0 ||
        data is! Map<String, dynamic> || data['probe'] != nonce || data['origin'] != uri.origin ||
        connection == null || connection.remotePort != 443) {
      throw ServerFailure.verify;
    }
    var address = connection.remoteAddress;
    if (address.rawAddress case [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 255, 255, _, _, _, _]) {
      address = InternetAddress.fromRawAddress(address.rawAddress.sublist(12));
    }
    if (candidate != null && candidate != address) throw ServerFailure.verify;
    return address;
  }

  Future<({List<int> samples, bool attempted})> _collect(
    InternetAddress address,
    int budget, {
    required bool icmp,
  }) async {
    final clock = Stopwatch()..start();
    final samples = <int>[];
    var attempted = false;
    for (var i = 0; i < 3 && !_closed; i++) {
      final timeout = min(850, budget - clock.elapsedMilliseconds);
      if (timeout <= 0) break;
      try {
        if (icmp) {
          final result = await _ping(address.rawAddress, timeout);
          if (result < 0) break;
          attempted = true;
          if (result > 0) samples.add(result);
        } else {
          final timer = Stopwatch()..start();
          final socket = await Socket.connect(address, 443, timeout: Duration(milliseconds: timeout));
          timer.stop();
          attempted = true;
          socket.destroy();
          samples.add(max(1, (timer.elapsedMicroseconds / 1000).round()));
        }
      } on SocketException {
        continue;
      } on TimeoutException {
        continue;
      } catch (_) {
        break;
      }
    }
    return (samples: List<int>.unmodifiable(samples), attempted: attempted);
  }

  static Future<int> _ping(List<int> address, int timeout) {
    return Isolate.run(() {
      final ping = LanNative.library.lookupFunction<
          Int32 Function(Pointer<Uint8>, Int32, Uint64, Int32),
          int Function(Pointer<Uint8>, int, int, int)>('OsmiumMobile_Ping');
      final peer = calloc<Uint8>(address.length);
      try {
        peer.asTypedList(address.length).setAll(0, address);
        final random = Random.secure();
        final nonce = (random.nextInt(1 << 31) << 32) | random.nextInt(1 << 32);
        return ping(peer, address.length, nonce, timeout);
      } finally {
        calloc.free(peer);
      }
    });
  }

  Future<(String?, int)> _locate(InternetAddress address, Duration limit) async {
    Future<(String, String)?> query(String url) async {
      try {
        final base = Uri.parse(url);
        final uri = base.replace(queryParameters: {...base.queryParameters, 'ip': address.address});
        final json = await _withClient(
          (client) => ServerProbe._json(client, uri, limit: 8192),
          limit: limit,
        );
        final data = json['data'] ?? json;
        if (data is! Map || data['ip'] is! String || InternetAddress.tryParse(data['ip']) != address) {
          return null;
        }
        String place(List<String> keys) {
          for (final key in keys) {
            final field = data[key];
            if (field is! String) continue;
            final name = field.trim();
            if (name.length > 42 ||
                const {'', '未知', 'unknown', 'n/a', '0'}.contains(name.toLowerCase()) ||
                !RegExp(r"^[\p{L}][\p{L}\p{M} .'-]*$", unicode: true).hasMatch(name)) {
              continue;
            }
            return name.replaceFirst(RegExp(r'(?<=[\u4e00-\u9fff])[省市]$'), '');
          }
          return '';
        }

        var area = place(['province', 'prov', 'region', 'country', 'ip_country_code', 'country_code']);
        final city = place(['city']);
        if (area.isEmpty) area = city;
        if (area.isEmpty) return null;
        return (area, area == city ? '' : city);
      } catch (_) {
        return null;
      }
    }

    String best(Iterable<String> names) {
      final totals = <String, int>{};
      final originals = <String, String>{};
      for (final name in names.where((n) => n.isNotEmpty)) {
        final key = name.toLowerCase();
        originals.putIfAbsent(key, () => name);
        totals[key] = (totals[key] ?? 0) + 1;
      }
      if (totals.isEmpty) return '';
      final winner = totals.entries.reduce((a, b) => a.value >= b.value ? a : b);
      return originals[winner.key]!;
    }

    final responses = await Future.wait(ServerProbe._providers.map(query));
    final valid = responses.nonNulls.toList();
    if (valid.isEmpty) return (null, 0);
    final area = best(valid.map((r) => r.$1));
    final matching = valid.where((r) => r.$1.toLowerCase() == area.toLowerCase());
    final city = best(matching.map((r) => r.$2));
    return (city.isEmpty ? area : '$area - $city', valid.length);
  }
}
