import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:osmium_mac/core/models/account_models.dart';
import 'package:osmium_mac/services/account/account_service.dart';
import 'package:osmium_mac/services/storage/secure_storage_service.dart';
import 'package:osmium_network/server_trust.dart';

class AccountAdapter implements HttpClientAdapter {
  AccountAdapter(this._handler);

  final ResponseBody Function(RequestOptions options) _handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.headers['DPoP'], isNotEmpty);
    expect(options.followRedirects, isFalse);
    requests.add(options);
    return _handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody jsonResponse(Map<String, Object?> body, {int statusCode = 200}) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );
}

Future<AccountService> makeAuthedAccount(AccountAdapter adapter) async {
  FlutterSecureStorage.setMockInitialValues({});
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  addTearDown(() => server.close(force: true));
  final origin = 'http://127.0.0.1:${server.port}';
  final signer = Ed25519();
  final key = await signer.newKeyPair();
  String encode(List<int> bytes) => base64Url.encode(bytes).replaceAll('=', '');
  final publicKey = encode((await key.extractPublicKey()).bytes);
  server.listen((request) async {
    final nonce = request.uri.queryParameters['nonce'];
    if (request.uri.path != '/api/auth/server-identity' || nonce == null) {
      request.response.statusCode = HttpStatus.notFound;
    } else {
      final issued = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final payload = utf8.encode('Osmium.Server.v1\n$origin\n$nonce\n$issued');
      final signature = await signer.sign(payload, keyPair: key);
      request.response.headers.contentType = ContentType.json;
      request.response.write(jsonEncode({
        'origin': origin,
        'nonce': nonce,
        'issued': issued,
        'publicKey': publicKey,
        'signature': encode(signature.bytes),
      }));
    }
    await request.response.close();
  });
  await ServerTrust.check(origin, enrolling: true);
  final dio = Dio(
    BaseOptions(
      baseUrl: origin,
      validateStatus: (_) => true,
    ),
  )..httpClientAdapter = adapter;
  final futureExpiry = DateTime.now().millisecondsSinceEpoch ~/ 1000 + 3600;
  return AccountService(
    SecureStorageService(),
    dio: dio,
    savedSession: AccountSessionData(
      serviceUrl: origin,
      userId: 'u1',
      email: 'user@example.com',
      username: 'user',
      stoken: 'stoken-1',
      stokenExpiresAtUnix: futureExpiry,
      ltoken: 'ltoken-1',
      ltokenExpiresAtUnix: futureExpiry,
    ),
  )..setApiBaseUrl(origin);
}
