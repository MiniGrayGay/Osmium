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
  static const _kFixedAccessCodeKey = 'osmium_fixed_access_code_v1';
  static const _kTemporaryCodeKey = 'osmium_temporary_code_v1';
  static const _kPendingLoginTicketsKey = 'osmium_pending_login_tickets_v1';
  static const _kConsumedLoginTicketsKey = 'osmium_consumed_login_tickets_v1';
  static const _maxPendingLoginTickets = 4;
  static const _loginTicketTtl = Duration(minutes: 10);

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

  static bool _expired(LoginTicket ticket) {
    final created = ticket.createdAtMs;
    if (created <= 0) return true;
    final age = DateTime.now().millisecondsSinceEpoch - created;
    return age > _loginTicketTtl.inMilliseconds || age < -60000;
  }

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
        for (final entry in tickets.entries)
          {'ticket': entry.key, 'consumed_at': entry.value},
      ]);

  Future<List<LoginTicket>?> loadPendingLoginTickets() async {
    try {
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
        if (_expired(value) || result.any((other) => _sameTicket(other, value))) {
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

  Future<Map<String, int>?> _loadConsumedLoginTickets() async {
    try {
      final raw = await _storage.read(key: _kConsumedLoginTicketsKey);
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
            age <= _loginTicketTtl.inMilliseconds) {
          result[ticket] = consumed;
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
    final operation = _ticketTail.then<bool>((_) async {
      final consumed = await _loadConsumedLoginTickets();
      if (consumed == null) return false;
      _consumedLoginTickets
        ..clear()
        ..addAll(consumed);
      await _persistConsumedLoginTickets();
      if (_consumedLoginTickets.containsKey(_identity(parsedTicket))) {
        return false;
      }
      final current = await loadPendingLoginTickets();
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
    _ticketTail = operation.then<void>((_) {}, onError: (_) {});
    try {
      return await operation;
    } catch (_) {
      return null;
    }
  }

  Future<bool?> beginLoginTicket(LoginTicket ticket) async {
    final identity = _identity(ticket);
    if (_expired(ticket) || _inFlightLoginTickets.contains(identity)) {
      return false;
    }
    // Claim before keychain I/O to make duplicate deep-link delivery atomic.
    _inFlightLoginTickets.add(identity);
    final operation = _ticketTail.then<bool?>((_) async {
      final consumed = await _loadConsumedLoginTickets();
      if (consumed == null) return null;
      _consumedLoginTickets
        ..clear()
        ..addAll(consumed);
      try {
        await _persistConsumedLoginTickets();
      } catch (_) {
        return null;
      }
      return _consumedLoginTickets.containsKey(identity) ? false : true;
    });
    _ticketTail = operation.then<void>((_) {}, onError: (_) {});
    try {
      final result = await operation;
      if (result != true) _inFlightLoginTickets.remove(identity);
      return result;
    } catch (_) {
      _inFlightLoginTickets.remove(identity);
      return null;
    }
  }

  Future<bool> completeLoginTicket(
    LoginTicket ticket, {
    required bool consumed,
  }) async {
    final identity = _identity(ticket);
    _inFlightLoginTickets.remove(identity);
    if (!consumed) return true;
    final operation = _ticketTail.then<bool>((_) async {
      final previous = await _loadConsumedLoginTickets();
      if (previous == null) return false;
      _consumedLoginTickets
        ..clear()
        ..addAll(previous)
        ..[identity] = DateTime.now().millisecondsSinceEpoch;
      try {
        await _persistConsumedLoginTickets();
      } catch (_) {
        return false;
      }
      final current = await loadPendingLoginTickets();
      if (current == null) return false;
      final next = current.where((item) => !_sameTicket(item, ticket)).toList();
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
    _ticketTail = operation.then<void>((_) {}, onError: (_) {});
    try {
      return await operation;
    } catch (_) {
      return false;
    }
  }
}
