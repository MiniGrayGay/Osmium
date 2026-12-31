import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:osmium_network/account_session.dart';

import '../../core/models/device_identity.dart';
import 'account_service.dart';

/// Handles requests sent by the Linux native broker over the shared desktop
/// MethodChannel. Request secrets stay in memory and responses contain only a
/// redacted account view.
class LinuxBrokerHandler {
  LinuxBrokerHandler({
    required AccountService account,
    required DeviceIdentity Function() identity,
  }) : _account = account,
       _identity = identity;

  static const channelName = 'com.osmium.mac/native';
  static const _maxRequestBytes = 64 * 1024;

  final AccountService _account;
  final DeviceIdentity Function() _identity;
  final MethodChannel _channel = const MethodChannel(channelName);
  bool _installed = false;

  Future<void> install() async {
    if (_installed) return;
    _installed = true;
    _channel.setMethodCallHandler(_handleMethodCall);
    try {
      await _channel.invokeMethod<void>('linuxBrokerReady');
    } catch (_) {
      // Native runners without the Linux broker simply ignore the handshake.
    }
  }

  void dispose() {
    if (!_installed) return;
    _installed = false;
    _channel.setMethodCallHandler(null);
  }

  Future<Object?> _handleMethodCall(MethodCall call) async {
    if (call.method != 'linuxBrokerRequest') throw MissingPluginException();
    return handleRequest(call.arguments);
  }

  Future<String> handleRequest(Object? raw) async {
    if (raw is! String || raw.length > _maxRequestBytes) {
      return _failure('invalid_broker_request');
    }
    dynamic decoded;
    try {
      decoded = jsonDecode(raw);
    } catch (_) {
      return _failure('invalid_broker_request');
    }
    if (decoded is! Map) return _failure('invalid_broker_request');
    final command = decoded['command']?.toString() ?? '';
    final allowed = switch (command) {
      'account' || 'account.whoami' => {'command', 'json'},
      'account.login-key' => {
        'command', 'login_key', 'code', 'json', 'terms', 'privacy',
        'accept_agreements'
      },
      'account.login-ticket' => {
        'command', 'ticket', 'state', 'json', 'accept_agreements'
      },
      _ => null,
    };
    if (allowed == null ||
        decoded.keys.any((key) => !allowed.contains(key.toString()))) {
      return _failure('invalid_broker_request');
    }
    if (decoded['json'] != true) return _failure('invalid_broker_request');
    try {
      if (command == 'account' || command == 'account.whoami') {
        return _whoami();
      }
      if (command == 'account.login-key') return await _loginKey(decoded);
      if (command == 'account.login-ticket') return await _loginTicket(decoded);
      return _failure('unsupported_broker_command');
    } catch (_) {
      return _failure('broker_request_failed');
    }
  }

  String _whoami() {
    final session = _account.session;
    if (!_account.isLoggedIn || session == null) {
      return _failure('not_authenticated');
    }
    return _success(session);
  }

  Future<String> _loginKey(Map<dynamic, dynamic> request) async {
    if (request['accept_agreements'] != true) {
      return _failure('agreements_required');
    }
    await _account.agreements.load();
    _account.agreements.setCombinedConsent(true);
    final key = request['login_key']?.toString().trim() ?? '';
    final code = request['code']?.toString().trim() ?? '';
    final terms = request['terms']?.toString().trim() ?? '';
    final privacy = request['privacy']?.toString().trim() ?? '';
    final agreementHeaders = terms.isNotEmpty && privacy.isNotEmpty
        ? <String, String>{
            'X-Osmium-Terms': terms,
            'X-Osmium-Privacy': privacy,
          }
        : null;
    if (key.isEmpty) return _failure('missing_login_key');
    var result = await _account.loginWithKey(
      loginKey: key,
      code: code.isEmpty ? null : code,
      identity: _identity(),
      agreementHeaders: agreementHeaders,
    );
    if (result.requiresTwoFa) {
      if (code.isEmpty) return _failure('two_factor_code_required');
      result = await _account.verifyTwoFaLogin(
        twoFaToken: result.twoFaToken,
        code: code,
        agreementHeaders: agreementHeaders,
      );
    }
    if (!result.ok || !_account.isLoggedIn || _account.session == null) {
      return _failure(_safeError(result.message, fallback: 'login_failed'));
    }
    final session = _account.session!;
    return _success(session);
  }

  Future<String> _loginTicket(Map<dynamic, dynamic> request) async {
    if (request['accept_agreements'] != true) {
      return _failure('agreements_required');
    }
    await _account.agreements.load();
    _account.agreements.setCombinedConsent(true);
    final ticket = request['ticket']?.toString().trim() ?? '';
    final state = request['state']?.toString().trim() ?? '';
    final parsed = LoginTicket.tryParse(
      Uri(
        scheme: 'osmium',
        host: 'login',
        queryParameters: {'ticket': ticket, 'state': state},
      ).toString(),
    );
    if (parsed == null) return _failure('invalid_login_ticket');
    final result = await _account.processLoginTicket(
      ticket: parsed,
      identity: _identity(),
    );
    if (result.needsCaptcha || result.challenge != null) {
      return _failure('captcha_required');
    }
    if (result.requiresTwoFa) return _failure('two_factor_required');
    if (result.isPending) return _failure('challenge_pending');
    return result.ok && _account.session != null
        ? _success(_account.session!)
        : _failure(_safeError(
            result.message,
            fallback: 'unsupported_ticket_exchange',
          ));
  }

  static String _safeError(String value, {required String fallback}) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed.length > 256 ||
        trimmed.contains(RegExp(r'[\r\n]'))) return fallback;
    return trimmed;
  }

  static String _success(AccountSessionData session) {
    final safe = session.toJson();
    return jsonEncode({
      'ok': true,
      'user': {
        'id': safe['user_id'] ?? '',
        'username': safe['username'] ?? '',
        'email': safe['email'] ?? '',
        'status': safe['locked'] == true ? 'locked' : 'authenticated',
        if ((safe['device_id'] ?? '').toString().isNotEmpty)
          'device_id': safe['device_id'],
        if (session.stokenExpiresAtUnix > 0)
          'expires_at': session.stokenExpiresAtUnix,
      },
    });
  }

  static String _failure(String error) =>
      jsonEncode({'ok': false, 'error': error});
}
