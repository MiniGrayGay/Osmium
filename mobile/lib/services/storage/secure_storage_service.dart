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
  final _consumedLoginTickets = <String>{};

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
  Future<List<LoginTicket>> loadPendingLoginTickets() async {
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
        final stamped = parsed == null
            ? null
            : LoginTicket(
                parsed.ticket,
                state: parsed.state,
                createdAtMs: createdAt > 0 ? createdAt : parsed.createdAtMs,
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
      return const [];
    }
  }

  static bool _sameTicket(LoginTicket a, LoginTicket b) =>
      a.ticket == b.ticket;

  static bool _isExpired(LoginTicket ticket) {
    final created = ticket.createdAtMs;
    if (created <= 0) return false;
    final age = DateTime.now().millisecondsSinceEpoch - created;
    return age > _loginTicketTtl.inMilliseconds || age < -60000;
  }

  Future<Set<String>> _loadConsumedTickets() async {
    try {
      final raw = await _storage.read(key: _consumedLoginTicketsKey);
      if (raw == null || raw.isEmpty) return <String>{};
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <String>{};
      final now = DateTime.now().millisecondsSinceEpoch;
      final valid = <String>{};
      for (final value in decoded) {
        if (value is! Map) continue;
        final ticket = value['ticket']?.toString().trim() ?? '';
        final at = int.tryParse(value['consumed_at']?.toString() ?? '') ?? 0;
        if (ticket.isNotEmpty && at > 0 && now - at <= _loginTicketTtl.inMilliseconds) {
          valid.add(ticket);
        }
      }
      return valid;
    } catch (_) {
      return <String>{};
    }
  }

  Future<void> _persistConsumedTickets() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final values = [
      for (final ticket in _consumedLoginTickets)
        {'ticket': ticket, 'consumed_at': now},
    ];
    await _storage.write(
      key: _consumedLoginTicketsKey,
      value: jsonEncode(values),
    );
  }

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

  Future<void> enqueueLoginTicket(LoginTicket ticket) async {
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
      return;
    }
    final safeTicket = validated;
    final operation = _ticketTail.then((_) async {
      _consumedLoginTickets.addAll(await _loadConsumedTickets());
      if (_consumedLoginTickets.contains(safeTicket.ticket) ||
          _isExpired(safeTicket)) {
        return;
      }
      final current = await loadPendingLoginTickets();
      final next = <LoginTicket>[
        safeTicket,
        ...current.where((item) => !_sameTicket(item, safeTicket)),
      ].take(_maxPendingLoginTickets).toList(growable: false);
      await _storage.write(
        key: _pendingLoginTicketsKey,
        value: encodePendingLoginTickets(next),
      );
    });
    _ticketTail = operation.catchError((_) {});
    try {
      await operation;
    } catch (_) {}
  }

  Future<void> removePendingLoginTicket(LoginTicket ticket) async {
    final operation = _ticketTail.then((_) async {
      final current = await loadPendingLoginTickets();
      final next = current.where((item) => !_sameTicket(item, ticket)).toList(growable: false);
      if (next.isEmpty) {
        await _storage.delete(key: _pendingLoginTicketsKey);
      } else {
        await _storage.write(
          key: _pendingLoginTicketsKey,
          value: encodePendingLoginTickets(next),
        );
      }
    });
    _ticketTail = operation.catchError((_) {});
    try {
      await operation;
    } catch (_) {}
  }

  Future<bool> beginLoginTicket(LoginTicket ticket) async {
    if (_isExpired(ticket) || _inFlightLoginTickets.contains(ticket.ticket)) {
      return false;
    }
    _consumedLoginTickets.addAll(await _loadConsumedTickets());
    if (_consumedLoginTickets.contains(ticket.ticket)) return false;
    _inFlightLoginTickets.add(ticket.ticket);
    return true;
  }

  Future<void> completeLoginTicket(
    LoginTicket ticket, {
    required bool consumed,
  }) async {
    _inFlightLoginTickets.remove(ticket.ticket);
    if (!consumed) return;
    _consumedLoginTickets.addAll(await _loadConsumedTickets());
    _consumedLoginTickets.add(ticket.ticket);
    await _persistConsumedTickets();
    await removePendingLoginTicket(ticket);
  }
}
