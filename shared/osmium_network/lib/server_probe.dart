import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:ffi/ffi.dart';

import 'lan_native.dart';
import 'official_servers.dart';
import 'route_ipv4.dart';

part 'src/edge_probe.dart';
part 'src/edge_dns.dart';

enum ServerFailure {
  dns,
  timeout,
  tls,
  cert,
  hostMismatch,
  redirect,
  denied,
  service,
  network,
  invalid,
  verify,
}

enum ServerAdvice { international, proxy, slow, unavailable, restricted }

class ServerHealth {
  const ServerHealth({
    required this.origin,
    this.region = NetworkRegion.unknown,
    this.verified = false,
    this.samples = const [],
    this.failure,
  });

  final String origin;
  final NetworkRegion region;
  final bool verified;
  final List<int> samples;
  final ServerFailure? failure;
  bool get unsafe => ServerProbe.certificateFailure(failure) || failure == ServerFailure.verify;
  bool get restricted =>
      unsafe ||
      failure == ServerFailure.redirect ||
      failure == ServerFailure.denied ||
      failure == ServerFailure.invalid;
  bool get available => samples.isNotEmpty && !restricted;
  bool get stable => available && samples.length >= 2;
  int? get latency {
    if (samples.isEmpty) return null;
    final sorted = samples.toList()..sort();
    return sorted[sorted.length ~/ 2];
  }
}

class ServerComparison {
  const ServerComparison(
    this.optimized,
    this.international,
    this.localVotes, {
    this.limited = false,
    this.preferMainland = false,
  });
  final bool limited;
  final bool preferMainland;
  bool get restricted =>
      limited || preferMainland || optimized.restricted || international.restricted;
  ServerComparison withLimit(bool value) => ServerComparison(
    optimized,
    international,
    localVotes,
    limited: value,
    preferMainland: preferMainland,
  );
  final ServerHealth optimized;
  final ServerHealth international;
  final List<NetworkRegion> localVotes;

  NetworkRegion get local {
    final counts = <NetworkRegion, int>{};
    for (final vote in localVotes) {
      if (vote != NetworkRegion.unknown) {
        counts[vote] = (counts[vote] ?? 0) + 1;
      }
    }
    if (counts.isEmpty) return NetworkRegion.unknown;
    final top = counts.values.reduce(max);
    for (final endpoint in [optimized, international]) {
      if (endpoint.verified && counts[endpoint.region] == top) return endpoint.region;
    }
    return counts.keys.firstWhere((region) => counts[region] == top);
  }

  NetworkRegion get _regionalPreference {
    if (local != NetworkRegion.unknown) return local;
    if (optimized.region == international.region || international.region == NetworkRegion.unknown) {
      return optimized.region;
    }
    return optimized.region == NetworkRegion.unknown ? international.region : NetworkRegion.unknown;
  }

  bool get mainland =>
      local == NetworkRegion.mainland ||
      local == NetworkRegion.unknown &&
          (optimized.region == NetworkRegion.mainland ||
              international.region == NetworkRegion.mainland);

  bool get routedAbroad =>
      local == NetworkRegion.mainland &&
      localVotes.where((v) => v == NetworkRegion.mainland).length >= 2 &&
      optimized.region != NetworkRegion.mainland &&
      optimized.region != NetworkRegion.unknown &&
      optimized.verified;

  bool get split =>
      optimized.region != NetworkRegion.unknown &&
      international.region != NetworkRegion.unknown &&
      optimized.region != international.region;

  bool _clearlyFaster(ServerHealth left, ServerHealth right) {
    if (!left.stable || !right.available) return false;
    final a = left.latency!;
    final b = right.latency!;
    return b >= 180 && b - a >= 80 && b >= a * 1.5;
  }

  ServerHealth? get recommended {
    if (restricted) return optimized.stable ? optimized : null;
    if (!optimized.available && !international.available) return null;
    if (optimized.available != international.available) {
      return optimized.available ? optimized : international;
    }
    if (optimized.stable != international.stable) {
      return optimized.stable ? optimized : international;
    }
    if (!optimized.stable) return null;
    if (_clearlyFaster(international, optimized)) return international;
    if (_clearlyFaster(optimized, international)) return optimized;
    if (mainland || _regionalPreference == NetworkRegion.hongKongMacau) return optimized;
    if (_regionalPreference == NetworkRegion.taiwan &&
        international.latency! <= optimized.latency! + 35) {
      return international;
    }
    if (international.latency! < optimized.latency!) return international;
    if (optimized.latency! < international.latency!) return optimized;
    return null;
  }

  ServerAdvice? advice(String selected) {
    final best = recommended;
    final endpoint = OfficialServers.official(selected);
    if (endpoint == null || best?.origin == endpoint) return null;
    if (restricted && endpoint == OfficialServers.international) return ServerAdvice.restricted;
    if (best == null || !best.stable) return null;
    final chosen = endpoint == OfficialServers.international ? international : optimized;
    if (!chosen.available) return ServerAdvice.unavailable;
    if (endpoint == OfficialServers.optimized && routedAbroad) return ServerAdvice.proxy;
    if (endpoint == OfficialServers.international && mainland) return ServerAdvice.international;
    if (!chosen.stable || _clearlyFaster(best, chosen)) return ServerAdvice.slow;
    return null;
  }
}

class AddressFamilyCheck {
  const AddressFamilyCheck({
    this.region = NetworkRegion.unknown,
    this.dnsMs,
    this.tcpMs,
    this.tlsMs,
    this.failure,
  });

  final NetworkRegion region;
  final int? dnsMs;
  final int? tcpMs;
  final int? tlsMs;
  final ServerFailure? failure;
}

class EndpointSample {
  const EndpointSample(this.elapsed, {this.status, this.failure, this.available, this.code});
  final int elapsed;
  final int? status;
  final ServerFailure? failure;
  final bool? available;
  final int? code;

  bool get certificate => failure == ServerFailure.cert || failure == ServerFailure.hostMismatch;

  String get description {
    final http = status == null ? '' : ' HTTP $status';
    final service = available == null ? '' : ' ok=$available code=$code';
    final outcome = failure == null
        ? 'completed'
        : certificate
        ? 'certificate verification failed (-5, ${failure!.name})'
        : 'failed (${failure!.name})';
    return '$outcome in $elapsed ms$http$service';
  }
}

class ServerProbe {
  static const _providers = [
    'https://ip9.com.cn/get',
    'https://www.i5p.com/api/ip',
    'https://api.myipdns.com/?lang=cn',
  ];
  static const _timeout = Duration(seconds: 4);
  static const _diagnosticTimeout = Duration(seconds: 8);
  static const _diagnosticConnect = Duration(milliseconds: 6500);
  final _clients = <HttpClient>{};
  bool _closed = false;

  void close() {
    _closed = true;
    for (final client in _clients) {
      client.close(force: true);
    }
    _clients.clear();
  }

  Future<T> _withClient<T>(
    Future<T> Function(HttpClient) task, {
    Duration limit = _timeout,
    Duration connectTimeout = const Duration(milliseconds: 2500),
  }) async {
    if (_closed) throw const SocketException('Closed');
    final client = HttpClient()
      ..autoUncompress = false
      ..connectionTimeout = connectTimeout;
    _clients.add(client);
    try {
      return await task(client).timeout(limit);
    } finally {
      _clients.remove(client);
      client.close(force: true);
    }
  }

  static Future<Map<String, dynamic>> _json(HttpClient client, Uri uri, {
    int limit = 1024,
    void Function(int)? onStatus,
    bool acceptUnavailable = false,
    void Function(HttpConnectionInfo?)? onConnection,
  }) async {
    final request = await client.getUrl(uri);
    request.followRedirects = false;
    request.headers.set(HttpHeaders.acceptHeader, 'application/json');
    request.headers.set(HttpHeaders.cacheControlHeader, 'no-cache');
    request.headers.set(HttpHeaders.acceptEncodingHeader, 'identity');
    final connection = onConnection != null ? request.connectionInfo : null;
    final response = await request.close();
    onConnection?.call(response.connectionInfo ?? connection);
    onStatus?.call(response.statusCode);
    if (response.statusCode != HttpStatus.ok &&
        !(acceptUnavailable && response.statusCode == HttpStatus.serviceUnavailable)) {
      throw switch (response.statusCode) {
        >= 300 && < 400 => ServerFailure.redirect,
        401 || 403 || 407 => ServerFailure.denied,
        429 => ServerFailure.service,
        >= 500 => ServerFailure.service,
        _ => ServerFailure.invalid,
      };
    }
    if (OfficialServers.isOfficial(uri.origin) &&
        response.headers.contentType?.mimeType != 'application/json') {
      throw response.headers.contentType?.mimeType == 'text/html'
          ? ServerFailure.redirect
          : ServerFailure.invalid;
    }
    if (response.contentLength > limit) throw ServerFailure.invalid;
    final bytes = <int>[];
    await for (final part in response) {
      if (bytes.length + part.length > limit) throw ServerFailure.invalid;
      bytes.addAll(part);
    }
    final result = jsonDecode(utf8.decode(bytes));
    if (result is! Map<String, dynamic>) throw ServerFailure.invalid;
    return result;
  }

  static final _random = Random.secure();

  static Future<Map<String, dynamic>> _regionData(HttpClient client, String origin, {void Function(int)? onStatus}) async {
    final id = List.generate(
      16,
      (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    final json = await _json(client, Uri.parse('$origin/api/network/region?probe=$id'), onStatus: onStatus);
    final data = json['data'];
    if (json['ok'] != true ||
        json['code'] != 0 ||
        data is! Map<String, dynamic> ||
        data['probe'] != id ||
        data['origin'] != origin ||
        data['verified'] is! bool ||
        !const {'mainland', 'other', 'unknown'}.contains(data['region'])) {
      throw ServerFailure.verify;
    }
    return data;
  }

  static NetworkRegion _region(Map<String, dynamic> json) {
    return switch (json) {
      {'region': 'other', 'area': 'tw'} => NetworkRegion.taiwan,
      {'region': 'other', 'area': 'hk-mo'} => NetworkRegion.hongKongMacau,
      {'region': 'mainland'} => NetworkRegion.mainland,
      {'region': 'other'} => NetworkRegion.other,
      _ => NetworkRegion.unknown,
    };
  }

  static NetworkRegion providerRegion(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    if (data is! Map || data['ip'] is! String || InternetAddress.tryParse(data['ip']) == null) {
      return NetworkRegion.unknown;
    }
    final code = (data['ip_country_code'] ?? data['country_code'] ?? '').toString().toUpperCase();
    final country = data['country']?.toString() ?? '';
    final area = [data['province'], data['region'], data['city'], country].join(' ');
    if (code == 'TW' || RegExp('台湾|臺灣|Taiwan', caseSensitive: false).hasMatch(area)) {
      return NetworkRegion.taiwan;
    }
    if (code == 'HK' ||
        code == 'MO' ||
        RegExp('香港|澳门|澳門|Hong Kong|Maca[ou]', caseSensitive: false).hasMatch(area)) {
      return NetworkRegion.hongKongMacau;
    }
    if (code == 'CN' || country == '中国' || country == '中国大陆' || country.toLowerCase() == 'china') {
      return NetworkRegion.mainland;
    }
    return RegExp(r'^[A-Z]{2}$').hasMatch(code) && code != 'ZZ' && code != 'XX'
        ? NetworkRegion.other
        : NetworkRegion.unknown;
  }

  static bool preferMainlandRoute(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    if (data is! Map) return false;
    final area = [data['province'], data['region']].join(' ').toLowerCase();
    return area.contains('新疆') || area.contains('xinjiang');
  }

  Future<(NetworkRegion, bool)> _local(String url) async {
    try {
      final data = await _withClient((client) => _json(client, Uri.parse(url), limit: 8192));
      final region = providerRegion(data);
      return (region, region == NetworkRegion.mainland && preferMainlandRoute(data));
    } catch (_) {
      return (NetworkRegion.unknown, false);
    }
  }

  static bool certificateFailure(ServerFailure? value) =>
      value == ServerFailure.tls ||
      value == ServerFailure.cert ||
      value == ServerFailure.hostMismatch;

  static ServerFailure? certificateIssue(Object error) {
    final text = error.toString().toLowerCase();
    if (text.contains('hostname mismatch') ||
        text.contains('host name mismatch') ||
        text.contains('certificate name mismatch') ||
        text.contains('bad_certificate_domain') ||
        text.contains('does not match') && text.contains('certificate')) {
      return ServerFailure.hostMismatch;
    }
    if (text.contains('certificate_verify_failed') ||
        text.contains('certificate verify failed') ||
        text.contains('certificate_unknown') ||
        text.contains('self-signed certificate') ||
        text.contains('sec_e_untrusted_root') ||
        text.contains('unknown ca') ||
        text.contains('remotecertificatechainerrors') ||
        text.contains('untrusted root') ||
        text.contains('unable to get local issuer') ||
        text.contains('self signed certificate') ||
        text.contains('certificate has expired') ||
        text.contains('cert_authority_invalid')) {
      return ServerFailure.cert;
    }
    return error is TlsException ? ServerFailure.tls : null;
  }

  static ServerFailure _failure(Object error) => switch (error) {
    ServerFailure type => type,
    TlsException() => certificateIssue(error) ?? ServerFailure.tls,
    TimeoutException() => ServerFailure.timeout,
    SocketException(osError: OSError(errorCode: -2 || -3 || 7 || 8 || 11001 || 11002)) =>
      ServerFailure.dns,
    FormatException() => ServerFailure.invalid,
    _ => ServerFailure.network,
  };

  Future<EndpointSample> checkHealth(String origin) async {
    if (!OfficialServers.endpoints.contains(origin)) throw ArgumentError.value(origin);
    final timer = Stopwatch()..start();
    int? status;
    try {
      final json = await _withClient(
        (client) => _json(
          client,
          Uri.parse('$origin/health'),
          onStatus: (value) => status = value,
          acceptUnavailable: true,
        ),
        limit: _diagnosticTimeout,
        connectTimeout: _diagnosticConnect,
      );
      final ok = json['ok'];
      final code = json['code'];
      if (ok is! bool || code is! int || (ok && (code != 0 || status != 200))) {
        throw ServerFailure.invalid;
      }
      return EndpointSample(max(1, timer.elapsedMilliseconds), status: status, available: ok, code: code);
    } catch (error) {
      return EndpointSample(timer.elapsedMilliseconds, status: status, failure: _failure(error));
    }
  }

  Future<List<EndpointSample>> measureRoute(String origin) async {
    if (!OfficialServers.endpoints.contains(origin)) throw ArgumentError.value(origin);
    final samples = <EndpointSample>[];
    final timer = Stopwatch()..start();
    int? status;
    try {
      await _withClient((client) async {
        for (var i = 0; i < 3 && !_closed; i++) {
          timer.reset();
          status = null;
          try {
            await _regionData(client, origin, onStatus: (value) => status = value).timeout(_diagnosticTimeout);
            samples.add(EndpointSample(max(1, timer.elapsedMilliseconds), status: status));
          } catch (error) {
            final failure = _failure(error);
            samples.add(EndpointSample(timer.elapsedMilliseconds, status: status, failure: failure));
            if (failure != ServerFailure.network) break;
          }
        }
      }, limit: const Duration(seconds: 16), connectTimeout: _diagnosticConnect);
    } catch (error) {
      samples.add(EndpointSample(timer.elapsedMilliseconds, status: status, failure: _failure(error)));
    }
    return List.unmodifiable(samples);
  }

  Future<ServerHealth> _check(String origin) async {
    final samples = <int>[];
    ServerFailure? failure;
    var region = NetworkRegion.unknown;
    var verified = false;
    ServerFailure? regionFailure;
    Future<void> location() async {
      try {
        final data = await _withClient((client) => _regionData(client, origin));
        region = _region(data);
        verified = data['verified'] == true;
      } catch (error) {
        regionFailure = _failure(error);
      }
    }

    Future<void> health() async {
      try {
        await _withClient((client) async {
          final timer = Stopwatch()..start();
          for (var i = 0; i < 3 && !_closed && timer.elapsed < _timeout; i++) {
            final current = Stopwatch()..start();
            try {
              final result = await _json(
                client,
                Uri.parse('$origin/health'),
              ).timeout(const Duration(milliseconds: 1900));
              if (result['ok'] != true || result['code'] != 0) throw ServerFailure.invalid;
              samples.add(current.elapsedMilliseconds.clamp(1, 9999));
            } catch (error) {
              failure = _failure(error);
              if (failure != ServerFailure.network && failure != ServerFailure.timeout) break;
            }
          }
        });
      } catch (error) {
        failure = _failure(error);
      }
    }

    await Future.wait([location(), health()]);
    if (certificateFailure(regionFailure) ||
        regionFailure == ServerFailure.verify ||
        (!certificateFailure(failure) &&
            (regionFailure == ServerFailure.denied ||
                regionFailure == ServerFailure.invalid ||
                regionFailure == ServerFailure.redirect))) {
      failure = regionFailure;
    }
    return ServerHealth(
      origin: origin,
      region: region,
      verified: verified,
      samples: List.unmodifiable(samples),
      failure: failure,
    );
  }

  Future<ServerHealth> check(String origin) {
    if (!OfficialServers.endpoints.contains(origin)) throw ArgumentError.value(origin);
    return _check(origin);
  }

  Future<ServerComparison> compare() async {
    final (main, international, local) = await (
      _check(OfficialServers.optimized),
      _check(OfficialServers.international),
      Future.wait(_providers.map(_local)),
    ).wait;
    return ServerComparison(
      main,
      international,
      local.map((v) => v.$1).toList(growable: false),
      preferMainland: local.where((v) => v.$2).length >= 2,
    );
  }

  Future<T> _withDirectClient<T>(
    Uri origin,
    Future<T> Function(HttpClient) action, {
    InternetAddress? address,
    InternetAddressType family = InternetAddressType.any,
    Duration limit = _timeout,
    void Function(int dns, int? tcp, int? tls)? onTimings,
  }) async {
    Socket? socket;
    var cancelled = false;
    try {
      return await _withClient((client) {
        client.connectionFactory = (uri, proxyHost, proxyPort) async {
          if (proxyHost != null || uri.origin != origin.origin) throw ServerFailure.network;
          final watch = Stopwatch()..start();
          final addresses = address == null
              ? await InternetAddress.lookup(uri.host, type: family)
              : [address];
          final dns = watch.elapsedMilliseconds;
          onTimings?.call(dns, null, null);
          if (addresses.isEmpty || cancelled || _closed) throw ServerFailure.dns;
          final pending = await Socket.startConnect(addresses.first, uri.port);
          if (cancelled || _closed) {
            pending.cancel();
            throw ServerFailure.network;
          }
          final secured = pending.socket.then((plain) async {
            socket = plain;
            if (cancelled || _closed) {
              plain.destroy();
              throw ServerFailure.network;
            }
            final tcp = watch.elapsedMilliseconds - dns;
            onTimings?.call(dns, tcp, null);
            final secure = await SecureSocket.secure(plain, host: uri.host);
            onTimings?.call(dns, tcp, watch.elapsedMilliseconds - dns - tcp);
            socket = secure;
            if (cancelled || _closed) secure.destroy();
            return secure;
          });
          return ConnectionTask.fromSocket(secured, () {
            pending.cancel();
            socket?.destroy();
          });
        };
        return action(client);
      }, limit: limit);
    } finally {
      cancelled = true;
      socket?.destroy();
    }
  }

  Future<AddressFamilyCheck> details(String origin, InternetAddressType family) async {
    if (!OfficialServers.endpoints.contains(origin)) throw ArgumentError.value(origin);
    int? dns, tcp, tls;
    try {
      final data = await _withDirectClient(
        Uri.parse(origin),
        (client) => _regionData(client, origin),
        family: family,
        onTimings: (resolve, connect, handshake) {
          dns = resolve;
          tcp = connect;
          tls = handshake;
        },
      );
      return AddressFamilyCheck(dnsMs: dns, tcpMs: tcp, tlsMs: tls, region: _region(data));
    } catch (error) {
      return AddressFamilyCheck(dnsMs: dns, tcpMs: tcp, tlsMs: tls, failure: _failure(error));
    }
  }
}
