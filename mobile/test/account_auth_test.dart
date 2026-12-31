import 'package:flutter_test/flutter_test.dart';
import 'package:osmium_network/account_session.dart';
import 'package:osmium_mobile/services/account/login_ticket_exchange.dart';
import 'package:osmium_mobile/core/models/device_identity.dart';

void main() {
  group('login deep links', () {
    test('accepts a one-time ticket and never treats a key or TOTP as a ticket', () {
      final parsed = LoginTicket.tryParse(
        'osmium://login?ticket=web-ticket-123&state=csrf-state',
      );
      expect(parsed?.ticket, 'web-ticket-123');
      expect(parsed?.state, 'csrf-state');
      expect(LoginTicket.tryParse('osmium://login?ticket=web-ticket-123'), isNull);
      expect(
        LoginTicket.tryParse('osmium://login?ticket=abc&login_key=secret'),
        isNull,
      );
      expect(
        LoginTicket.tryParse('osmium://login?totp=123456'),
        isNull,
      );
    });
  });

  test('redacted session status excludes every credential', () {
    final snapshot = AccountSessionSnapshot.fromStoredJson({
      'user_id': 'u-1',
      'email': 'person@example.com',
      'username': 'Person',
      'stoken': 'stoken-secret',
      'ltoken': 'ltoken-secret',
      'two_fa_token': 'two-fa-secret',
      'stoken_expires_at': 9999999999,
      'ltoken_expires_at': 9999999999,
      'two_fa_enabled': true,
    });
    final redacted = snapshot.toRedactedJson();
    expect(redacted['email'], 'pe***@example.com');
    expect(redacted.containsKey('stoken'), isFalse);
    expect(redacted.containsKey('ltoken'), isFalse);
    expect(redacted.containsKey('two_fa_token'), isFalse);
    expect(snapshot.toRedactedString(), isNot(contains('stoken-secret')));
  });

  test('unsupported ticket exchange is explicit and makes no protocol claim', () async {
    final result = await const UnsupportedLoginTicketExchange().exchange(
      ticket: const LoginTicket('web-ticket', state: 'state'),
      identity: const DeviceIdentity(deviceId: '123456', deviceName: 'Test'),
    );
    expect(result.ok, isFalse);
    expect(result.httpStatusCode, 501);
    expect(result.message, 'unsupported_ticket_exchange');
  });
}
