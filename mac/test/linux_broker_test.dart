import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import '../lib/services/account/account_service.dart';
import '../lib/services/account/linux_broker_handler.dart';
import '../lib/services/storage/secure_storage_service.dart';
import '../lib/core/models/device_identity.dart';

void main() {
  test('Linux broker rejects malformed and unknown requests without secrets', () async {
    final account = AccountService(SecureStorageService());
    final handler = LinuxBrokerHandler(
      account: account,
      identity: () => const DeviceIdentity(deviceId: '123456789', deviceName: 'Test'),
    );
    addTearDown(account.dispose);

    final malformed = jsonDecode(await handler.handleRequest('{')) as Map;
    expect(malformed['ok'], isFalse);
    expect(malformed['error'], 'invalid_broker_request');

    final unknown = jsonDecode(await handler.handleRequest(
      jsonEncode({'command': 'account.secret'}),
    )) as Map;
    expect(unknown['ok'], isFalse);
    expect(unknown['error'], 'unsupported_broker_command');
    expect(jsonEncode(unknown), isNot(contains('stoken')));

    final ticket = jsonDecode(await handler.handleRequest(jsonEncode({
      'command': 'account.login-ticket',
      'ticket': 'ticket',
      'state': 'state',
      'json': true,
    }))) as Map;
    expect(ticket['ok'], isFalse);
    expect(ticket['error'], 'invalid_broker_request');

  });
}
