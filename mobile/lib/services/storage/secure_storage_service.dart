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
  static const _maxPendingLoginTickets = 4;
  Future<void> _ticketTail = Future<void>.value();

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
        if (parsed == null || result.any((item) => _sameTicket(item, parsed))) {
          continue;
        }
        result.add(parsed);
        if (result.length == _maxPendingLoginTickets) break;
      }
      return List.unmodifiable(result);
    } catch (_) {
      return const [];
    }
  }

  static bool _sameTicket(LoginTicket a, LoginTicket b) =>
      a.ticket == b.ticket && a.state == b.state;

  Future<void> enqueueLoginTicket(LoginTicket ticket) async {
    final normalized = LoginTicket(ticket.ticket.trim(), state: ticket.state.trim());
    final validated = LoginTicket.tryParse(
      Uri(scheme: 'osmium', host: 'login', queryParameters: {
        'ticket': normalized.ticket,
        if (normalized.state.isNotEmpty) 'state': normalized.state,
      }).toString(),
    );
    if (validated == null) {
      return;
    }
    final operation = _ticketTail.then((_) async {
      final current = await loadPendingLoginTickets();
      final next = <LoginTicket>[
        validated,
        ...current.where((item) => !_sameTicket(item, validated)),
      ].take(_maxPendingLoginTickets).toList(growable: false);
      await _storage.write(
        key: _pendingLoginTicketsKey,
        value: jsonEncode([
          for (final item in next)
            {'ticket': item.ticket, 'state': item.state},
        ]),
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
          value: jsonEncode(next),
        );
      }
    });
    _ticketTail = operation.catchError((_) {});
    try {
      await operation;
    } catch (_) {}
  }
}
