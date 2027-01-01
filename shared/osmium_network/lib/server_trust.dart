import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart' as hashes;
import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'device_secrets.dart';
import 'official_servers.dart';

abstract final class ServerTrust {
  static const _officialKey = 'ytXUp2-Ubs64w0IeRivqCr39Q-wwQ_7ca_i-MpB-Idc';
  static const secrets = DeviceSecrets(FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    mOptions: MacOsOptions(
      accountName: 'flutter_secure_storage_service',
      groupId: null,
      useDataProtectionKeyChain: false,
    ),
  ));
  static final _clock = Stopwatch()..start();
  static final _verified = <String, int>{};
  static final _pending = <String, Future<String>>{};
  static final _signers = <String, Future<SimpleKeyPair>>{};
  static final _algorithm = Ed25519();
  static final _random = Random.secure();

  static String _encode(List<int> bytes) => base64Url.encode(bytes).replaceAll('=', '');
  static List<int> _decode(String text, int size) {
    final bytes = base64Url.decode(base64Url.normalize(text));
    if (bytes.length != size || _encode(bytes) != text) throw const FormatException();
    return bytes;
  }

  static String origin(String address) =>
      OfficialServers.normalizeInput(address) ?? (throw const FormatException());
  static String domain(String address) {
    final value = origin(address);
    return OfficialServers.isOfficial(value) ? OfficialServers.optimized : value;
  }

  static String suffix(String address) {
    final service = domain(address);
    return service == OfficialServers.optimized ? '' : '_${hashes.sha256.convert(utf8.encode(service))}';
  }

  static Future<bool> enrolled(String address) async {
    final server = origin(address);
    return OfficialServers.isOfficial(server) || await secrets.containsKey(key: _pinName(server));
  }

  static String _pinName(String server) => 'osmium_server_pin_v1${suffix(server)}';
  static String _keyName(String server) => 'osmium_proof_v1${suffix(server)}';

  static Future<String> check(String address, {bool enrolling = false, HttpClient Function()? client}) async {
    final server = origin(address);
    final cached = _verified[server] ?? 0;
    if (!enrolling && cached > _clock.elapsedMilliseconds) return server;
    final active = _pending[server];
    if (!enrolling && active != null) return active;
    final task = _validate(server, enrolling, client);
    if (!enrolling) _pending[server] = task;
    try {
      return await task;
    } finally {
      if (identical(_pending[server], task)) _pending.remove(server);
    }
  }

  static Future<String> _validate(String server, bool enrolling, HttpClient Function()? client) async {
    final official = OfficialServers.isOfficial(server);
    final expected = official ? _officialKey : await secrets.read(key: _pinName(server));
    if (expected == null && !enrolling) throw const FormatException();
    final nonce = List.generate(32, (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
    final http = (client?.call() ?? HttpClient())..connectionTimeout = const Duration(seconds: 6);
    try {
      final payload = await (() async {
        final req = await http.getUrl(Uri.parse('$server/api/auth/server-identity?nonce=$nonce'));
        req.followRedirects = false;
        final response = await req.close();
        if (response.statusCode != 200 || response.contentLength > 4096) throw const FormatException();
        final bytes = <int>[];
        await for (final part in response) {
          if (bytes.length + part.length > 4096) throw const FormatException();
          bytes.addAll(part);
        }
        return jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      })().timeout(const Duration(seconds: 10));
      final key = payload['publicKey'] as String;
      final issued = payload['issued'] as int;
      if (payload['origin'] != server || payload['nonce'] != nonce ||
          (DateTime.now().millisecondsSinceEpoch ~/ 1000 - issued).abs() > 120 ||
          (expected != null && key != expected) || (!official && key == _officialKey)) {
        throw const FormatException();
      }
      final signed = Signature(_decode(payload['signature'] as String, 64),
          publicKey: SimplePublicKey(_decode(key, 32), type: KeyPairType.ed25519));
      if (!await _algorithm.verify(utf8.encode('Osmium.Server.v1\n$server\n$nonce\n$issued'), signature: signed)) {
        throw const FormatException();
      }
      if (expected == null) {
        final prior = await secrets.read(key: _pinName(server));
        if (prior != null && prior != key) throw const FormatException();
        await secrets.write(key: _pinName(server), value: key);
        if (await secrets.read(key: _pinName(server)) != key) throw const FormatException();
      }
      if (_verified.length >= 32) _verified.clear();
      _verified[server] = _clock.elapsedMilliseconds + 60000;
      return server;
    } finally {
      http.close(force: true);
    }
  }

  static Future<SimpleKeyPair> _loadKey(String server) async {
    final name = _keyName(server);
    var seed = await secrets.read(key: name);
    if (seed == null) {
      final candidate = _encode(List.generate(32, (_) => _random.nextInt(256)));
      await secrets.write(key: name, value: candidate);
      seed = await secrets.read(key: name);
      if (seed != candidate) throw const FormatException();
    }
    return _algorithm.newKeyPairFromSeed(_decode(seed!, 32));
  }

  static Future<String> proof(String method, Uri uri, String? token) async {
    final server = domain(uri.origin);
    final pending = _signers.putIfAbsent(server, () => _loadKey(server));
    final SimpleKeyPair key;
    try {
      key = await pending;
    } catch (_) {
      if (identical(pending, _signers[server])) _signers.remove(server);
      rethrow;
    }
    final pub = await key.extractPublicKey();
    String part(Map<String, Object> value) => _encode(utf8.encode(jsonEncode(value)));
    final header = part({
      'typ': 'dpop+jwt', 'alg': 'EdDSA',
      'jwk': {'kty': 'OKP', 'crv': 'Ed25519', 'x': _encode(pub.bytes)},
    });
    final body = part({
      'htm': method, 'htu': uri.origin + uri.path,
      'iat': DateTime.now().millisecondsSinceEpoch ~/ 1000,
      'jti': _encode(List.generate(24, (_) => _random.nextInt(256))),
      if (token != null && token.isNotEmpty) 'ath': _encode(hashes.sha256.convert(utf8.encode(token)).bytes),
    });
    final input = '$header.$body';
    final signed = await _algorithm.sign(ascii.encode(input), keyPair: key);
    return '$input.${_encode(signed.bytes)}';
  }
}
