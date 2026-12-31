import 'dart:convert';

/// A platform-neutral view of an Osmium account session.
///
/// The desktop and mobile clients still keep their platform-specific session
/// classes for UI compatibility.  This snapshot is the common wire/storage
/// shape used when a caller only needs to move account state between those
/// clients.  [toRedactedJson] and [redactedStatus] deliberately omit every
/// bearer credential.
class AccountSessionSnapshot {
  const AccountSessionSnapshot({
    required this.userId,
    this.email = '',
    this.username = '',
    this.stoken = '',
    this.stokenExpiresAtUnix = 0,
    this.ltoken = '',
    this.ltokenExpiresAtUnix = 0,
    this.recoveryEmail = '',
    this.hasRecoveryEmail = false,
    this.accountStatus = 'active',
    this.locked = false,
    this.hasEmail = true,
    this.hasPassword = true,
    this.twoFaEnabled = false,
    this.assignedDeviceId,
    this.serviceUrl = '',
  });

  final String userId;
  final String email;
  final String recoveryEmail;
  final bool hasRecoveryEmail;
  final String username;
  final String stoken;
  final int stokenExpiresAtUnix;
  final String ltoken;
  final int ltokenExpiresAtUnix;
  final String accountStatus;
  final bool locked;
  final bool hasEmail;
  final bool hasPassword;
  final bool twoFaEnabled;
  final String? assignedDeviceId;
  final String serviceUrl;

  bool get isProfileComplete => hasEmail && hasPassword;
  bool get isLoggedIn => isStokenValid;
  String get maskedEmail => maskAccountEmail(email);

  bool get isStokenValid => _isValid(stoken, stokenExpiresAtUnix);
  bool get isLtokenValid => _isValid(ltoken, ltokenExpiresAtUnix);

  static bool _isValid(String token, int expiry) {
    if (token.isEmpty) return false;
    if (expiry <= 0) return true;
    return DateTime.now().millisecondsSinceEpoch ~/ 1000 < expiry - 30;
  }

  /// The identity and account flags safe to expose to logs and diagnostics.
  RedactedAccountStatus get redactedStatus => RedactedAccountStatus(
    userId: userId,
    username: username,
    maskedEmail: maskAccountEmail(email),
    accountStatus: accountStatus,
    locked: locked,
    hasEmail: hasEmail,
    hasPassword: hasPassword,
    hasRecoveryEmail: hasRecoveryEmail,
    twoFaEnabled: twoFaEnabled,
    assignedDeviceId: assignedDeviceId,
  );

  /// Alias useful at call sites that treat the snapshot as a status object.
  RedactedAccountStatus get redacted => redactedStatus;

  /// Safe-by-default serialization for diagnostics and broker responses.
  Map<String, dynamic> toJson({bool includeSecrets = false}) {
    if (!includeSecrets) return toRedactedJson();
    final result = <String, dynamic>{
      'user_id': userId,
      'email': email,
      'recovery_email': recoveryEmail,
      'has_recovery_email': hasRecoveryEmail,
      'username': username,
      'stoken_expires_at': stokenExpiresAtUnix,
      'ltoken_expires_at': ltokenExpiresAtUnix,
      'account_status': accountStatus,
      'locked': locked,
      'has_email': hasEmail,
      'has_password': hasPassword,
      'two_fa_enabled': twoFaEnabled,
      if (assignedDeviceId != null && assignedDeviceId!.isNotEmpty)
        'device_id': assignedDeviceId,
      if (serviceUrl.isNotEmpty) '_account_service': serviceUrl,
    };
    result['stoken'] = stoken;
    result['ltoken'] = ltoken;
    return result;
  }

  /// Explicit secure-storage serialization. Callers must opt in to tokens.
  Map<String, dynamic> toSecureJson() => toJson(includeSecrets: true);

  Map<String, dynamic> toRedactedJson() => redactedStatus.toJson();

  String toRedactedString() => jsonEncode(toRedactedJson());

  factory AccountSessionSnapshot.fromStoredJson(Map<String, dynamic> json) {
    final hasEmail = json['has_email'] != false;
    final hasRecovery = json['has_recovery_email'] == true;
    final hasPassword = json['has_password'] != false;
    return AccountSessionSnapshot(
      userId: _text(json['user_id']),
      email: hasEmail ? _text(json['email']) : '',
      recoveryEmail: hasRecovery ? _text(json['recovery_email']) : '',
      hasRecoveryEmail: hasRecovery,
      username: _text(json['username']),
      stoken: _text(json['stoken']),
      stokenExpiresAtUnix: _number(json['stoken_expires_at']),
      ltoken: _text(json['ltoken']),
      ltokenExpiresAtUnix: _number(json['ltoken_expires_at']),
      accountStatus: _text(json['account_status'], fallback: 'active'),
      locked: json['locked'] == true,
      hasEmail: hasEmail,
      hasPassword: hasPassword,
      twoFaEnabled: json['two_fa_enabled'] == true,
      assignedDeviceId: _nullableText(json['device_id']),
      serviceUrl: _text(json['_account_service']),
    );
  }

  factory AccountSessionSnapshot.fromJson(Map<String, dynamic> json) =>
      AccountSessionSnapshot.fromStoredJson(json);

  /// Converts a successful login envelope where expiry values are durations.
  factory AccountSessionSnapshot.fromLoginPayload(
    Map<String, dynamic> json, {
    DateTime? now,
  }) {
    final epoch = (now ?? DateTime.now()).millisecondsSinceEpoch ~/ 1000;
    final stokenExpiresIn = _number(json['stoken_expires_in']);
    final ltokenExpiresIn = _number(json['ltoken_expires_in']);
    final status = _text(json['account_status'], fallback: 'active');
    final hasEmail = json['has_email'] != false;
    final hasRecovery = json['has_recovery_email'] == true;
    final hasPassword = json['has_password'] != false;
    return AccountSessionSnapshot(
      userId: _text(json['user_id']),
      email: hasEmail ? _text(json['email']) : '',
      recoveryEmail: hasRecovery ? _text(json['recovery_email']) : '',
      hasRecoveryEmail: hasRecovery,
      username: _text(json['username']),
      stoken: _text(json['stoken']),
      stokenExpiresAtUnix:
          stokenExpiresIn > 0 ? epoch + stokenExpiresIn : 0,
      ltoken: _text(json['ltoken']),
      ltokenExpiresAtUnix:
          ltokenExpiresIn > 0 ? epoch + ltokenExpiresIn : 0,
      accountStatus: status,
      locked: json['locked'] == true || status.toLowerCase() == 'locked',
      hasEmail: hasEmail,
      hasPassword: hasPassword,
      twoFaEnabled: json['two_fa_enabled'] == true,
      assignedDeviceId: _nullableText(json['device_id']),
      serviceUrl: _text(json['_account_service']),
    );
  }

  static String _text(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }

  static String? _nullableText(Object? value) {
    final text = _text(value);
    return text.isEmpty ? null : text;
  }

  static int _number(Object? value) => value is num
      ? value.toInt()
      : int.tryParse(value?.toString() ?? '') ?? 0;
}

/// Account state that can safely be placed in logs, crash reports, or UI
/// diagnostics.  It contains no session token, login key, TOTP, or 2FA token.
class RedactedAccountStatus {
  const RedactedAccountStatus({
    required this.userId,
    required this.username,
    required this.maskedEmail,
    required this.accountStatus,
    required this.locked,
    required this.hasEmail,
    required this.hasPassword,
    required this.hasRecoveryEmail,
    required this.twoFaEnabled,
    this.assignedDeviceId,
  });

  final String userId;
  final String username;
  final String maskedEmail;
  final String accountStatus;
  final bool locked;
  final bool hasEmail;
  final bool hasPassword;
  final bool hasRecoveryEmail;
  final bool twoFaEnabled;
  final String? assignedDeviceId;

  String get email => maskedEmail;
  bool get isLocked => locked;

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'username': username,
    'email': maskedEmail,
    'account_status': accountStatus,
    'locked': locked,
    'has_email': hasEmail,
    'has_password': hasPassword,
    'has_recovery_email': hasRecoveryEmail,
    'two_fa_enabled': twoFaEnabled,
    if (assignedDeviceId != null && assignedDeviceId!.isNotEmpty)
      'device_id': assignedDeviceId,
  };

  @override
  String toString() => jsonEncode(toJson());
}

// Keep likely call-site spellings source-compatible while the common name is
// RedactedAccountStatus.
typedef AccountStatusSnapshot = RedactedAccountStatus;
typedef AccountRedactedStatus = RedactedAccountStatus;

String maskAccountEmail(Object? value) {
  final email = value?.toString().trim() ?? '';
  final at = email.lastIndexOf('@');
  if (at < 1 || at == email.length - 1) return '';
  final local = email.substring(0, at);
  final visible = local.runes.length <= 3 ? 1 : 2;
  final prefix = String.fromCharCodes(local.runes.take(visible));
  return '$prefix***${email.substring(at)}';
}

/// A one-time ticket delivered by `osmium://login`.
///
/// Login keys, TOTP values, and `two_fa_token` are intentionally rejected as
/// URL parameters.  They must be entered into the in-app flow and sent only
/// over the authenticated HTTPS request body.
class LoginTicket {
  const LoginTicket(this.ticket, {this.state = '', this.createdAtMs = 0});

  final String ticket;
  final String state;
  final int createdAtMs;

  static const _forbidden = {
    'key',
    'login_key',
    'loginkey',
    'totp',
    'otp',
    'two_fa_token',
    'twofatoken',
  };

  static LoginTicket? tryParse(String raw) {
    final trimmed = raw.replaceAll(RegExp(r'[\u0000-\u001F\u007F]'), '').trim();
    if (trimmed.isEmpty || trimmed.length > 2048) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null || uri.scheme.toLowerCase() != 'osmium' ||
        uri.host.toLowerCase() != 'login' || uri.userInfo.isNotEmpty ||
        uri.hasPort || uri.fragment.isNotEmpty || uri.path.isNotEmpty) {
      return null;
    }
    final allParams = uri.queryParametersAll;
    const allowed = {'ticket', 'state'};
    if (allParams.length != allowed.length ||
        allParams.keys.any((key) => !allowed.contains(key)) ||
        allParams.values.any((values) => values.length != 1) ||
        allParams.keys.any((key) => _forbidden.contains(key.toLowerCase()))) {
      return null;
    }
    final queryTicket = allParams['ticket']?.single.trim() ?? '';
    final state = allParams['state']?.single.trim() ?? '';
    final ticket = queryTicket;
    if (ticket.isEmpty || ticket.length > 1024 || state.isEmpty ||
        ticket.contains(RegExp(r'[\u0000-\u001F\u007F&=#?]')) ||
        state.length > 512 ||
        state.contains(RegExp(r'[\u0000-\u001F\u007F&=#?]'))) return null;
    return LoginTicket(
      ticket,
      state: state,
      createdAtMs: DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  String toString() =>
      'LoginTicket(${ticket.length} chars, state: ${state.length} chars)';
}
