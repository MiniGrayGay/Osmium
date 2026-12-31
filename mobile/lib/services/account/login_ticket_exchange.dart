import 'package:osmium_network/account_session.dart';

import '../../core/constants/osmium_constants.dart';
import '../../core/models/account_models.dart';
import '../../core/models/device_identity.dart';

/// Adapter boundary for the future server-side one-time ticket exchange.
///
/// Keeping this protocol separate prevents a deep link from being mistaken for
/// a login key.  Until the matching server endpoint is deployed, the default
/// implementation returns an explicit unsupported result and performs no HTTP
/// request.
abstract interface class LoginTicketExchangeAdapter {
  Future<AccountApiResult<AccountSessionData>> exchange({
    required LoginTicket ticket,
    required DeviceIdentity identity,
  });
}

class UnsupportedLoginTicketExchange implements LoginTicketExchangeAdapter {
  const UnsupportedLoginTicketExchange();

  @override
  Future<AccountApiResult<AccountSessionData>> exchange({
    required LoginTicket ticket,
    required DeviceIdentity identity,
  }) async {
    return const AccountApiResult(
      ok: false,
      httpStatusCode: 501,
      code: OsmiumErrorCode.unsupportedTicketExchange,
      message: 'unsupported_ticket_exchange',
    );
  }
}
