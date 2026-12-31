import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:osmium_network/account_session.dart';
import 'package:osmium_network/account_vault.dart';
import 'package:osmium_network/device_secrets.dart';

import 'package:osmium_mobile/core/models/account_models.dart';

class SecureStorageService {

  static const _storage = DeviceSecrets(FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  ));
  static const _pendingLoginTicketsKey = 'osmium_pending_login_tickets_v1';
  static const _consumedLoginTicketsKey = 'osmium_consumed_login_tickets_v1';
  static const _maxPendingLoginTickets = 4;
  static const _loginTicketTtl = Duration(minutes: 10);
  Future<void> _ticketTail = Future<void>.value();
  final _inFlightLoginTickets = <String>{};
  final _consumedLoginTickets = <String, int>{};

  late final AccountVault _vault = AccountVault(_storage);
  AccountVault get sessions => _vault;

  Future<AccountSessionData?> loadAccountSession() async {
    try {
      final data = await sessions.loadActive();
      return data == null ? null : AccountSessionData.fromStoredJson(data);
    } catch (_) {
      return null;
    }
  }

  /// Loads one-time web login tickets queued by a cold or warm deep link.
  /// Tickets remain encrypted by the same device secure storage as sessions.
  Future<List<LoginTicket>?> loadPendingLoginTickets() async {
    try {
      final raw = await _storage.read(key: _pendingLoginTicketsKey);
      if (raw == null || raw.isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      final result = <LoginTicket>[];
      var changed = false;
      for (final value in decoded) {
        final rawTicket = value is Map
            ? value['ticket']?.toString().trim() ?? ''
            : value?.toString().trim() ?? '';
        final rawState = value is Map
            ? value['state']?.toString().trim() ?? ''
            : '';
        final parsed = LoginTicket.tryParse(
          Uri(scheme: 'osmium', host: 'login', queryParameters: {
            'ticket': rawTicket,
            if (rawState.isNotEmpty) 'state': rawState,
          }).toString(),
        );
        final createdAt = value is Map
            ? int.tryParse(value['created_at']?.toString() ?? '') ?? 0
            : 0;
        final stamped = parsed == null || createdAt <= 0
            ? null
            : LoginTicket(
                parsed.ticket,
                state: parsed.state,
                createdAtMs: createdAt,
              );
        if (stamped == null ||
            _isExpired(stamped) ||
            result.any((item) => _sameTicket(item, stamped))) {
          changed = true;
          continue;
        }
        result.add(stamped);
        if (result.length == _maxPendingLoginTickets) break;
      }
      if (changed) {
        if (result.isEmpty) {
          await _storage.delete(key: _pendingLoginTicketsKey);
        } else {
          await _storage.write(
            key: _pendingLoginTicketsKey,
            value: encodePendingLoginTickets(result),
          );
        }
      }
      return List.unmodifiable(result);
    } catch (_) {
      return null;
    }
  }

  static String _identity(LoginTicket ticket) => '${ticket.ticket}\u0000${ticket.state}';
  static bool _sameTicket(LoginTicket a, LoginTicket b) => _identity(a) == _identity(b);

  static bool _isExpired(LoginTicket ticket) {
    final created = ticket.createdAtMs;
    if (created <= 0) return false;
    final age = DateTime.now().millisecondsSinceEpoch - created;
    return age > _loginTicketTtl.inMilliseconds || age < -60000;
  }

  Future<Map<String, int>?> _loadConsumedTickets() async {
    try {
      final raw = await _storage.read(key: _consumedLoginTicketsKey);
      if (raw == null || raw.isEmpty) return <String, int>{};
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <String, int>{};
      final now = DateTime.now().millisecondsSinceEpoch;
      final valid = <String, int>{};
      for (final value in decoded) {
        if (value is! Map) continue;
        final ticket = value['ticket']?.toString().trim() ?? '';
        final at = int.tryParse(value['consumed_at']?.toString() ?? '') ?? 0;
        final age = now - at;
        if (ticket.isNotEmpty && at > 0 &&
            age >= 0 && age <= _loginTicketTtl.inMilliseconds) {
          valid[ticket] = at;
        }
      }
      return valid;
    } catch (_) {
      return null;
    }
  }

  Future<void> _persistConsumedTickets() async {
    final values = [
      for (final entry in _consumedLoginTickets.entries)
        {'ticket': entry.key, 'consumed_at': entry.value},
    ];
    await _storage.write(
      key: _consumedLoginTicketsKey,
      value: jsonEncode(values),
    );
  }

  static String encodeConsumedLoginTickets(Map<String, int> tickets) =>
      jsonEncode([
        for (final entry in tickets.entries)
          {'ticket': entry.key, 'consumed_at': entry.value},
      ]);

  /// Serializes ticket records explicitly because [LoginTicket] itself is not
  /// JSON encodable.  The queue never writes a live object instance.
  static String encodePendingLoginTickets(Iterable<LoginTicket> tickets) =>
      jsonEncode([
        for (final item in tickets)
          {
            'ticket': item.ticket,
            'state': item.state,
            'created_at': item.createdAtMs,
          },
      ]);

  Future<bool?> enqueueLoginTicket(LoginTicket ticket) async {
    final normalized = LoginTicket(
      ticket.ticket.trim(),
      state: ticket.state.trim(),
      createdAtMs: ticket.createdAtMs > 0
          ? ticket.createdAtMs
          : DateTime.now().millisecondsSinceEpoch,
    );
    final parsed = LoginTicket.tryParse(
      Uri(scheme: 'osmium', host: 'login', queryParameters: {
        'ticket': normalized.ticket,
        if (normalized.state.isNotEmpty) 'state': normalized.state,
      }).toString(),
    );
    final validated = parsed == null
        ? null
        : LoginTicket(
            parsed.ticket,
            state: parsed.state,
            createdAtMs: normalized.createdAtMs,
          );
    if (validated == null) {
      return false;
    }
    final safeTicket = validated;
    final operation = _ticketTail.then<bool?>((_) async {
      final consumed = await _loadConsumedTickets();
      if (consumed == null) return null;
      _consumedLoginTickets
        ..clear()
        ..addAll(consumed);
      await _persistConsumedTickets();
      if (_consumedLoginTickets.containsKey(_identity(safeTicket))) {
        return false;
      }
      final current = await loadPendingLoginTickets();
      if (current == null) return null;
      final existing = current
          .where((item) => _sameTicket(item, safeTicket))
          .firstOrNull;
      final value = LoginTicket(
        safeTicket.ticket,
        state: safeTicket.state,
        // Keep the original queue timestamp across duplicate URL deliveries.
        createdAtMs: existing?.createdAtMs ?? safeTicket.createdAtMs,
      );
      if (_isExpired(value)) return false;
      final next = <LoginTicket>[
        value,
        ...current.where((item) => !_sameTicket(item, value)),
      ].take(_maxPendingLoginTickets).toList(growable: false);
      await _storage.write(
        key: _pendingLoginTicketsKey,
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

  Future<bool> removePendingLoginTicket(LoginTicket ticket) async {
    final operation = _ticketTail.then<bool>((_) async {
      final current = await loadPendingLoginTickets();
      if (current == null) return false;
      final next = current.where((item) => !_sameTicket(item, ticket)).toList(growable: false);
      if (next.isEmpty) {
        await _storage.delete(key: _pendingLoginTicketsKey);
      } else {
        await _storage.write(
          key: _pendingLoginTicketsKey,
          value: encodePendingLoginTickets(next),
        );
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

  Future<bool?> beginLoginTicket(LoginTicket ticket) async {
    final identity = _identity(ticket);
    if (_isExpired(ticket) || _inFlightLoginTickets.contains(identity)) {
      return false;
    }
    // Claim synchronously before the first await so concurrent deep-link
    // deliveries cannot both start a one-time exchange.
    _inFlightLoginTickets.add(identity);
    final operation = _ticketTail.then<bool?>((_) async {
      final loaded = await _loadConsumedTickets();
      if (loaded == null) return null;
      _consumedLoginTickets
        ..clear()
        ..addAll(loaded);
      try {
        await _persistConsumedTickets();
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
      final loaded = await _loadConsumedTickets();
      if (loaded == null) return false;
      _consumedLoginTickets
        ..clear()
        ..addAll(loaded);
      _consumedLoginTickets[identity] = DateTime.now().millisecondsSinceEpoch;
      try {
        await _persistConsumedTickets();
      } catch (_) {
        return false;
      }
      final current = await loadPendingLoginTickets();
      if (current == null) return false;
      final next = current.where((item) => !_sameTicket(item, ticket)).toList();
      try {
        if (next.isEmpty) {
          await _storage.delete(key: _pendingLoginTicketsKey);
        } else {
          await _storage.write(
            key: _pendingLoginTicketsKey,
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
