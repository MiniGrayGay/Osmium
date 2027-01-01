import 'package:flutter/widgets.dart';
import 'package:osmium_network/client_locale.dart';

import '../l10n/generated/app_localizations.dart';

export 'package:osmium_network/client_locale.dart' show AppLanguage, ClientLocale;
export '../l10n/generated/app_localizations.dart' show AppLocalizations;

extension LocalizedContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Each desktop window has its own Flutter isolate. Services without a widget
/// context use the same generated messages as the window's localization delegate.
AppLocalizations _messages = lookupAppLocalizations(ClientLocale.resolve(null));
AppLocalizations get appStrings => _messages;
String get appLanguageTag => ClientLocale.match(_messages.localeName) ?? 'en-US';
void setAppLocale(Locale locale) {
  _messages = lookupAppLocalizations(locale);
}

String languageName(Locale locale) =>
    ClientLocale.names[ClientLocale.tag(locale)]!;
