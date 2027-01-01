import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:osmium_network/account_vault.dart';
import 'package:osmium_network/account_session.dart';
import 'package:osmium_network/device_secrets.dart';

import '../../core/models/account_models.dart';

class SecureStorageService {
  // Keep these values explicit because the native osmium-cli target reads the
  // same Flutter AccountVault item directly from Keychain.
  static const keychainService = 'flutter_secure_storage_service';
  String serverSuffix = '';
  String get _kFixedAccessCodeKey => 'osmium_fixed_access_code_v1$serverSuffix';
  String get _kTemporaryCodeKey => 'osmium_temporary_code_v1$serverSuffix';
  static const _kPendingLoginTicketsKey = 'osmium_pending_login_tickets_v1';
  static const _kConsumedLoginTicketsKey = 'osmium_consumed_login_tickets_v1';
  static const _maxPendingLoginTickets = 4;
  static const _loginTicketTtl = LoginTicket.lifetime;

  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    // The data-protection keychain needs keychain-access-groups, which an
    // ad-hoc signature cannot carry; the login keychain still encrypts.
    mOptions: MacOsOptions(
      accountName: keychainService,
      // No access group is used. This keeps the login keychain item readable
      // by both the app and the signed osmium-cli helper.
      groupId: null,
      useDataProtectionKeyChain: false,
    ),
  );

  late final AccountVault _vault = AccountVault(DeviceSecrets(_storage));
  AccountVault get sessions => _vault;
  Future<void> _ticketTail = Future<void>.value();
  final _inFlightLoginTickets = <String>{};
  final _consumedLoginTickets = <String, int>{};

  Future<AccountSessionData?> loadAccountSession() async {
    try {
      final data = await sessions.loadActive();
      return data == null ? null : AccountSessionData.fromStoredJson(data);
    } catch (_) {
      return null;
    }
  }

  Future<String> loadTemporaryCode() async {
    try {
      return await _storage.read(key: _kTemporaryCodeKey) ?? '';
    } catch (_) {
      return '';
    }
  }

  Future<void> saveTemporaryCode(String code) =>
      _storage.write(key: _kTemporaryCodeKey, value: code);

  Future<String> loadFixedAccessCode() async {
    try {
      return await _storage.read(key: _kFixedAccessCodeKey) ?? '';
    } catch (_) {
      return '';
    }
  }

  Future<void> saveFixedAccessCode(String code) => code.isEmpty
      ? _storage.delete(key: _kFixedAccessCodeKey)
      : _storage.write(key: _kFixedAccessCodeKey, value: code);

  static String _identity(LoginTicket ticket) => '${ticket.ticket}\u0000${ticket.state}';
  static bool _sameTicket(LoginTicket a, LoginTicket b) => _identity(a) == _identity(b);

  /// Serializes every ticket queue read, cleanup, and write against the same
  /// tail so keychain read-modify-write operations cannot lose updates.
  Future<T> _serializeTicket<T>(Future<T> Function() operation) {
    final result = _ticketTail.then<T>((_) => operation());
    _ticketTail = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  static bool _expired(LoginTicket ticket) {
    final created = ticket.createdAtMs;
    if (created <= 0) return true;
    final age = DateTime.now().millisecondsSinceEpoch - created;
    return age >= _loginTicketTtl.inMilliseconds || age < 0;
  }

  bool _isConsumed(LoginTicket ticket) =>
      _consumedLoginTickets.containsKey(ticket.replayKey);

  static String encodePendingLoginTickets(Iterable<LoginTicket> tickets) =>
      jsonEncode([
        for (final ticket in tickets)
          {
            'ticket': ticket.ticket,
            'state': ticket.state,
            'created_at': ticket.createdAtMs,
          },
      ]);

  static String encodeConsumedLoginTickets(Map<String, int> tickets) =>
      jsonEncode([
        for (final entry in tickets.entries.toList().reversed.take(128))
          {'ticket': entry.key, 'consumed_at': entry.value},
      ]);

  Future<List<LoginTicket>?> loadPendingLoginTickets() =>
      _serializeTicket(_loadPendingLoginTicketsUnlocked);

  Future<List<LoginTicket>?> _loadPendingLoginTicketsUnlocked() async {
    try {
      final consumed = await _loadConsumedLoginTicketsUnlocked();
      if (consumed == null) return null;
      _consumedLoginTickets
        ..clear()
        ..addAll(consumed);
      final raw = await _storage.read(key: _kPendingLoginTicketsKey);
      if (raw == null || raw.isEmpty) return <LoginTicket>[];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <LoginTicket>[];
      final result = <LoginTicket>[];
      var changed = false;
      for (final item in decoded) {
        if (item is! Map) {
          changed = true;
          continue;
        }
        final ticket = item['ticket']?.toString().trim() ?? '';
        final state = item['state']?.toString().trim() ?? '';
        final created = int.tryParse(item['created_at']?.toString() ?? '') ?? 0;
        final parsed = LoginTicket.tryParse(
          Uri(scheme: 'osmium', host: 'login', queryParameters: {
            'ticket': ticket,
            'state': state,
          }).toString(),
        );
        if (parsed == null || created <= 0) {
          changed = true;
          continue;
        }
        final value = LoginTicket(
          parsed.ticket,
          state: parsed.state,
          createdAtMs: created,
        );
        if (_expired(value) ||
            _isConsumed(value) ||
            result.any((other) => _sameTicket(other, value))) {
          changed = true;
          continue;
        }
        result.add(value);
        if (result.length == _maxPendingLoginTickets) break;
      }
      if (changed) {
        if (result.isEmpty) {
          await _storage.delete(key: _kPendingLoginTicketsKey);
        } else {
          await _storage.write(
            key: _kPendingLoginTicketsKey,
            value: encodePendingLoginTickets(result),
          );
        }
      }
      return result;
    } catch (_) {
      // A keychain read failure is unavailable, never an empty queue. This
      // prevents a transient error from deleting a valid ticket or tombstone.
      return null;
    }
  }

  Future<Map<String, int>?> _loadConsumedLoginTicketsUnlocked() async {
    try {
      final raw = await _storage.read(key: _kConsumedLoginTicketsKey);
      if (raw != null && raw.length > 32768) return null;
      if (raw == null || raw.isEmpty) return <String, int>{};
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <String, int>{};
      final now = DateTime.now().millisecondsSinceEpoch;
      final result = <String, int>{};
      for (final item in decoded) {
        if (item is! Map) continue;
        final ticket = item['ticket']?.toString().trim() ?? '';
        final consumed = int.tryParse(item['consumed_at']?.toString() ?? '') ?? 0;
        final age = now - consumed;
        if (ticket.isNotEmpty && consumed > 0 && age >= 0 &&
            age < _loginTicketTtl.inMilliseconds) {
          final digest = LoginTicket.storedDigest(ticket);
          if (digest != null) result[digest] = consumed;
        }
      }
      return result;
    } catch (_) {
      return null;
    }
  }

  Future<void> _persistConsumedLoginTickets() => _storage.write(
    key: _kConsumedLoginTicketsKey,
    value: encodeConsumedLoginTickets(_consumedLoginTickets),
  );

  Future<bool?> enqueueLoginTicket(LoginTicket ticket) async {
    final created = ticket.createdAtMs > 0
        ? ticket.createdAtMs
        : DateTime.now().millisecondsSinceEpoch;
    final parsed = LoginTicket.tryParse(
      Uri(scheme: 'osmium', host: 'login', queryParameters: {
        'ticket': ticket.ticket.trim(),
        'state': ticket.state.trim(),
      }).toString(),
    );
    if (parsed == null) return false;
    final parsedTicket = parsed;
    try {
      return await _serializeTicket<bool>(() async {
        final consumed = await _loadConsumedLoginTicketsUnlocked();
        if (consumed == null) return false;
        _consumedLoginTickets
          ..clear()
          ..addAll(consumed);
        await _persistConsumedLoginTickets();
        if (_isConsumed(parsedTicket)) return false;
        final current = await _loadPendingLoginTicketsUnlocked();
        if (current == null) return false;
        final existing = current
            .where((item) => _sameTicket(item, parsedTicket))
            .firstOrNull;
        final value = LoginTicket(
          parsedTicket.ticket,
          state: parsedTicket.state,
          // Preserve the first-seen timestamp when the same raw URL is replayed.
          createdAtMs: existing?.createdAtMs ?? created,
        );
        if (_expired(value)) return false;
        final next = <LoginTicket>[
          value,
          ...current.where((item) => !_sameTicket(item, value)),
        ].take(_maxPendingLoginTickets).toList(growable: false);
        await _storage.write(
          key: _kPendingLoginTicketsKey,
          value: encodePendingLoginTickets(next),
        );
        return true;
      });
    } catch (_) {
      return null;
    }
  }

  Future<bool> removePendingLoginTicket(LoginTicket ticket) =>
      _serializeTicket<bool>(() async {
        try {
          final current = await _loadPendingLoginTicketsUnlocked();
          if (current == null) return false;
          final next = current
              .where((item) => !_sameTicket(item, ticket))
              .toList(growable: false);
          if (next.isEmpty) {
            await _storage.delete(key: _kPendingLoginTicketsKey);
          } else {
            await _storage.write(
              key: _kPendingLoginTicketsKey,
              value: encodePendingLoginTickets(next),
            );
          }
          return true;
        } catch (_) {
          return false;
        }
      });

  Future<bool?> beginLoginTicket(LoginTicket ticket) async {
    final identity = ticket.replayKey;
    if (_expired(ticket) || _inFlightLoginTickets.contains(identity)) {
      return false;
    }
    // Claim before keychain I/O to make duplicate deep-link delivery atomic.
    _inFlightLoginTickets.add(identity);
    try {
      final result = await _serializeTicket<bool?>(() async {
        final consumed = await _loadConsumedLoginTicketsUnlocked();
        if (consumed == null) return null;
        _consumedLoginTickets
          ..clear()
          ..addAll(consumed);
        try {
          await _persistConsumedLoginTickets();
        } catch (_) {
          return null;
        }
        return _isConsumed(ticket) ? false : true;
      });
      if (result != true) _inFlightLoginTickets.remove(identity);
      return result;
    } catch (_) {
      _inFlightLoginTickets.remove(identity);
      return null;
    }
  }

  Future<void> clearPendingLoginTickets() =>
      _serializeTicket<void>(() async {
        try {
          await _storage.delete(key: _kPendingLoginTicketsKey);
        } catch (_) {}
        _inFlightLoginTickets.clear();
      });

  Future<void> clearLoginTicketQueue() =>
      _serializeTicket<void>(() async {
        _consumedLoginTickets.clear();
        _inFlightLoginTickets.clear();
        try {
          await _storage.delete(key: _kPendingLoginTicketsKey);
          await _storage.delete(key: _kConsumedLoginTicketsKey);
        } catch (_) {}
      });

  Future<bool> completeLoginTicket(
    LoginTicket ticket, {
    required bool consumed,
  }) async {
    final identity = ticket.replayKey;
    _inFlightLoginTickets.remove(identity);
    if (!consumed) return true;
    try {
      return await _serializeTicket<bool>(() async {
        final previous = await _loadConsumedLoginTicketsUnlocked();
        if (previous == null) return false;
        _consumedLoginTickets
          ..clear()
          ..addAll(previous)
          ..[ticket.replayKey] = DateTime.now().millisecondsSinceEpoch;
        try {
          await _persistConsumedLoginTickets();
        } catch (_) {
          return false;
        }
        final current = await _loadPendingLoginTicketsUnlocked();
        if (current == null) return false;
        final next = current
            .where((item) => !_sameTicket(item, ticket) && !_isConsumed(item))
            .toList(growable: false);
        try {
          if (next.isEmpty) {
            await _storage.delete(key: _kPendingLoginTicketsKey);
          } else {
            await _storage.write(
              key: _kPendingLoginTicketsKey,
              value: encodePendingLoginTickets(next),
            );
          }
        } catch (_) {
          return false;
        }
        return true;
      });
    } catch (_) {
      return false;
    }
  }
}
