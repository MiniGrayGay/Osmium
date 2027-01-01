import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'package:flutter/services.dart';
import 'package:osmium_network/account_session.dart';

import '../../core/models/account_models.dart';
import '../../core/models/device_identity.dart';
import 'account_service.dart';

/// Handles requests sent by the Linux native broker over the shared desktop
/// MethodChannel. Request secrets stay in memory and responses contain only a
/// redacted account view.
class LinuxBrokerHandler {
  LinuxBrokerHandler({
    required AccountService account,
    required DeviceIdentity Function() identity,
    this.solveCaptcha,
  }) : _account = account,
       _identity = identity;

  static const channelName = 'com.osmium.mac/native';
  static const _maxRequestBytes = 64 * 1024;

  final AccountService _account;
  final DeviceIdentity Function() _identity;
  final MethodChannel _channel = const MethodChannel(channelName);
  bool _installed = false;
  bool _authenticating = false;
  final Future<Map<String, dynamic>?> Function(AccountChallengeInfo)? solveCaptcha;
  ({String keyHash, String token, String server, String device})? _email;
  Timer? _emailExpiry;

  void _forgetEmail() {
    _emailExpiry?.cancel();
    _emailExpiry = null;
    _email = null;
  }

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
    _forgetEmail();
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
        'command', 'login_key', 'code', 'json', 'accept_agreements', 'factor'
      },
      'account.login-ticket' => {
        'command', 'ticket', 'state', 'json', 'accept_agreements'
      },
      _ => null,
    };
    if (allowed == null) return _failure('unsupported_broker_command');
    if (decoded.keys.any((key) => !allowed.contains(key.toString()))) {
      return _failure('invalid_broker_request');
    }
    if (decoded['json'] != true) return _failure('invalid_broker_request');
    try {
      if (command == 'account' || command == 'account.whoami') {
        return _whoami();
      }
      if (_authenticating) return _failure('login_in_progress');
      if (_account.isLoggedIn) return _failure('already_authenticated');
      _authenticating = true;
      try {
        return command == 'account.login-key'
            ? await _loginKey(decoded)
            : await _loginTicket(decoded);
      } finally {
        _authenticating = false;
      }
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
    final key = request['login_key'];
    final code = request['code'];
    final email = request['factor'] == 'email';
    if (key is! String || !RegExp(r'^osmk_[A-Za-z0-9_-]{19,123}$').hasMatch(key) ||
        code is! String || (code.isNotEmpty && !RegExp(r'^\d{6}$').hasMatch(code)) ||
        (request.containsKey('factor') && !email)) return _failure('invalid_broker_request');
    final server = _account.apiBaseUrl;
    final identity = _identity();
    bool current() => _account.apiBaseUrl == server && !_account.isLoggedIn &&
        _identity().deviceId == identity.deviceId;
    final keyHash = sha256.convert(utf8.encode(key)).toString();
    AccountApiResult<AccountSessionData> result;
    if (email && code.isNotEmpty) {
      final pending = _email;
      if (pending == null || pending.keyHash != keyHash || pending.server != server ||
          pending.device != identity.deviceId || !_account.agreements.accepted) {
        return _failure('two_factor_expired');
      }
      _forgetEmail();
      result = await _account.verifyTwoFaLogin(
        twoFaToken: pending.token,
        code: code,
        email: true,
      );
    } else {
      _forgetEmail();
      await _account.agreements.load();
      if (!current() || !_account.agreements.ready) return _failure('agreements_required');
      _account.agreements.setCombinedConsent(true);
      result = await _account.loginWithKey(
        loginKey: key,
        code: code.isEmpty ? null : code,
        identity: identity,
      );
      if (result.requiresTwoFa && email) {
        if (!current() || result.twoFaToken.isEmpty) return _failure('two_factor_expired');
        final sent = await _account.sendFactorEmail(
          result.twoFaToken, solveCaptcha ?? (_) async => null, current,
        );
        if (sent == null || !current()) return _failure('email_2fa_delivery_failed');
        _email = (keyHash: keyHash, token: result.twoFaToken, server: server, device: identity.deviceId);
        _emailExpiry = Timer(const Duration(minutes: 5), _forgetEmail);
        return jsonEncode({'ok': true, 'awaiting_email': true});
      }
    }
    if (result.needsCaptcha) return _failure('captcha_required');
    if (result.requiresTwoFa) return _failure('two_factor_code_required');
    if (!result.ok || !_account.isLoggedIn || _account.session == null ||
        server != _account.apiBaseUrl || result.data?.userId != _account.session?.userId) {
      return _failure(_safeError(result.message, fallback: 'login_failed'));
    }
    return _success(_account.session!);
  }

  Future<String> _loginTicket(Map<dynamic, dynamic> request) async {
    if (request['accept_agreements'] != true) {
      return _failure('agreements_required');
    }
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
    final server = _account.apiBaseUrl;
    await _account.agreements.load();
    if (server != _account.apiBaseUrl || _account.isLoggedIn || !_account.agreements.ready) {
      return _failure('agreements_required');
    }
    _account.agreements.setCombinedConsent(true);
    final result = await _account.processLoginTicket(
      ticket: parsed,
      identity: _identity(),
    );
    if (result.needsCaptcha || result.challenge != null) {
      return _failure('captcha_required');
    }
    if (result.requiresTwoFa) return _failure('two_factor_required');
    if (result.isPending) return _failure('challenge_pending');
    return result.ok && _account.isLoggedIn && server == _account.apiBaseUrl &&
        result.data?.userId == _account.session?.userId
        ? _success(_account.session!)
        : _failure(_safeError(
            result.message,
            fallback: 'unsupported_ticket_exchange',
          ));
  }

  static String _safeError(String value, {required String fallback}) {
    const allowed = {
      'ticket_expired', 'ticket_storage_unavailable', 'invalid_login_ticket',
      'agreements_required', 'forbidden', 'captcha_required',
      'login_ticket_in_flight_or_consumed', 'login_ticket_expired_or_consumed',
    };
    return allowed.contains(value) ? value : fallback;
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
