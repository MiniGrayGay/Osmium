import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

class RelayProbeScope {
  final _stops = <void Function()>{};
  bool _closed = false;
  bool get closed => _closed;

  void close() {
    _closed = true;
    for (final stop in _stops.toList()) {
      stop();
    }
    _stops.clear();
  }
}

Future<List<int>> measureRelayPath(
  dynamic candidate,
  Duration timeout, {
  RelayProbeScope? scope,
  List<String>? details,
}) async {
  final samples = [0, 0];
  if (candidate is! Map || candidate['url'] is! String || candidate['address'] is! String) {
    return samples;
  }
  final url = Uri.tryParse(candidate['url'] as String);
  final ip = InternetAddress.tryParse(candidate['address'] as String);
  if (url == null ||
      url.scheme != 'https' ||
      url.host.isEmpty ||
      url.port < 1 ||
      url.port > 65535 ||
      !RegExp(r'^[a-zA-Z0-9.-]{1,253}$').hasMatch(url.host) ||
      (InternetAddress.tryParse(url.host) != null && url.host != ip?.address) ||
      url.path != '/relay' ||
      url.hasQuery ||
      url.hasFragment ||
      url.userInfo.isNotEmpty ||
      ip == null ||
      ip.type != InternetAddressType.IPv4) {
    return samples;
  }
  final bytes = ip.rawAddress;
  final a = bytes[0], b = bytes[1], c = bytes[2];
  if (a == 0 ||
      a == 10 ||
      a == 127 ||
      a >= 224 ||
      a == 169 && b == 254 ||
      a == 192 && (b == 168 || b == 0 && (c == 0 || c == 2) || b == 88 && c == 99) ||
      a == 198 && (b == 18 || b == 19 || b == 51 && c == 100) ||
      a == 203 && b == 0 && c == 113 ||
      a == 172 && b >= 16 && b <= 31 ||
      a == 100 && b >= 64 && b <= 127) {
    return samples;
  }
  for (var i = 0; i < samples.length; i++) {
    if (scope?.closed == true) break;
    samples[i] = await probeRelaySample(
      ip,
      url,
      timeout,
      scope: scope,
      note: details == null ? null : (text) => details[i] = text,
    );
  }
  return samples;
}

/// Measure one previously validated relay endpoint.
Future<int> probeRelaySample(
  InternetAddress ip,
  Uri url,
  Duration timeout, {
  RelayProbeScope? scope,
  void Function(String)? note,
}) async {
  // SecureSocket.secure detaches its TCP socket before TLS completes.
  // Keep the raw handle so even a stalled handshake can be closed.
  RawSocket? socket;
  RawSecureSocket? secure;
  final clock = Stopwatch()..start();
  final maximum = scope == null ? 2500 : timeout.inMilliseconds;
  ConnectionTask<RawSocket>? opening;
  var expired = false;
  void abort() {
    opening?.cancel();
    (secure ?? socket)?.close();
  }

  scope?._stops.add(abort);
  final deadline = scope == null
      ? null
      : Timer(timeout, () {
          expired = true;
          abort();
        });
  note?.call('Unexpected or incomplete relay response.');
  try {
    if (scope == null) {
      socket = await RawSocket.connect(ip, url.port, timeout: timeout);
    } else {
      opening = await RawSocket.startConnect(ip, url.port);
      if (scope.closed || expired) opening.cancel();
      socket = await opening.socket;
      opening = null;
      if (scope.closed || expired) return 0;
    }
    final tcpRtt = clock.elapsedMilliseconds.clamp(1, maximum);
    final connected = socket;
    connected.setOption(SocketOption.tcpNoDelay, true);
    secure = await RawSecureSocket.secure(connected, host: url.host).timeout(timeout);
    if (scope?.closed == true || expired) return 0;
    final random = Random.secure();
    final nonce = List.generate(8, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
    clock.reset();
    final request = ascii.encode(
      'HEAD /relay-ping?n=$nonce HTTP/1.1\r\n'
      'Host: ${url.authority}\r\nConnection: close\r\n\r\n',
    );
    var sent = 0;
    final headers = StringBuffer();
    var size = 0;
    await for (final event in secure.timeout(timeout)) {
      if (clock.elapsed >= timeout) break;
      if (event == RawSocketEvent.write) {
        sent += secure.write(request, sent);
        secure.writeEventsEnabled = sent < request.length;
        continue;
      }
      if (event != RawSocketEvent.read) break;
      final chunk = secure.read();
      if (chunk == null) continue;
      size += chunk.length;
      if (size > 2048) break;
      headers.write(latin1.decode(chunk));
      final text = headers.toString();
      final end = text.indexOf('\r\n\r\n');
      if (end < 0) continue;
      final lines = text.substring(0, end).split('\r\n');
      if (lines.first.startsWith('HTTP/1.1 404 ')) {
        note?.call('TLS verified, HTTP 404, legacy TCP handshake: $tcpRtt ms.');
        return tcpRtt;
      } else if (lines.first.startsWith('HTTP/1.1 204 ') &&
          lines.skip(1).any((line) => line.toLowerCase() == 'x-osmium-pong: $nonce')) {
        final elapsed = clock.elapsedMilliseconds.clamp(1, maximum);
        note?.call('TLS verified, HTTP 204, pong verified: $elapsed ms.');
        return elapsed;
      }
      break;
    }
  } catch (error) {
    note?.call(switch (error) {
      TimeoutException() => 'Timed out.',
      TlsException() => 'TLS handshake failed.',
      SocketException() => 'TCP connection failed.',
      _ => 'Connection closed.',
    });
  } finally {
    deadline?.cancel();
    scope?._stops.remove(abort);
    if (expired) note?.call('Timed out.');
    await (secure ?? socket)?.close();
  }
  return 0;
}
