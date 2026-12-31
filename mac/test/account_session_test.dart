import 'package:flutter_test/flutter_test.dart';
import 'package:osmium_network/account_session.dart';

void main() {
  test('shared session snapshot preserves state and redacts credentials', () {
    final snapshot = AccountSessionSnapshot.fromLoginPayload(
      {
        'user_id': 'u-1',
        'email': 'person@example.com',
        'username': 'Person',
        'stoken': 'sensitive-stoken',
        'ltoken': 'sensitive-ltoken',
        'stoken_expires_in': 300,
        'ltoken_expires_in': 300,
      },
      now: DateTime.fromMillisecondsSinceEpoch(1700000000000),
    );
    expect(snapshot.stoken, 'sensitive-stoken');
    expect(snapshot.redactedStatus.maskedEmail, 'pe***@example.com');
    expect(snapshot.toJson(), isNot(containsPair('stoken', 'sensitive-stoken')));
    expect(snapshot.toJson(includeSecrets: false),
        isNot(containsPair('stoken', 'sensitive-stoken')));
    expect(snapshot.toRedactedString(), isNot(contains('sensitive-ltoken')));
  });
}
