import 'dart:ui';

abstract final class ClientLocale {
  static const names = <String, String>{
    'de-DE': 'Deutsch',
    'en-US': 'English (US)',
    'es-ES': 'Español (España)',
    'es-MX': 'Español (México)',
    'fr-FR': 'Français',
    'hi-IN': 'हिन्दी',
    'id-ID': 'Bahasa Indonesia',
    'it-IT': 'Italiano',
    'ja-JP': '日本語',
    'ko-KR': '한국어',
    'pt-BR': 'Português (Brasil)',
    'ru-RU': 'Русский',
    'zh-CN': '简体中文',
    'zh-HK': '繁體中文（香港）',
    'zh-TW': '繁體中文（台灣）',
  };

  static const supported = <Locale>[
    Locale('de', 'DE'),
    Locale('en', 'US'),
    Locale('es', 'ES'),
    Locale('es', 'MX'),
    Locale('fr', 'FR'),
    Locale('hi', 'IN'),
    Locale('id', 'ID'),
    Locale('it', 'IT'),
    Locale('ja', 'JP'),
    Locale('ko', 'KR'),
    Locale('pt', 'BR'),
    Locale('ru', 'RU'),
    Locale('zh', 'CN'),
    Locale('zh', 'HK'),
    Locale('zh', 'TW'),
  ];

  static const _americanSpanish = {
    '419',
    'AR',
    'BO',
    'BZ',
    'CL',
    'CO',
    'CR',
    'CU',
    'DO',
    'EC',
    'GT',
    'HN',
    'MX',
    'NI',
    'PA',
    'PE',
    'PR',
    'PY',
    'SV',
    'US',
    'UY',
    'VE',
  };

  static String? match(String? value) {
    if (value == null || value.isEmpty || value.length > 64) return null;
    if (names.containsKey(value)) return value;
    final parts = value.replaceAll('_', '-').toUpperCase().split('-');
    switch (parts.first) {
      case 'ZH':
        if (parts.contains('HANS')) return 'zh-CN';
        if (parts.contains('HK') || parts.contains('MO')) return 'zh-HK';
        return parts.contains('HANT') || parts.contains('TW')
            ? 'zh-TW'
            : 'zh-CN';
      case 'ES':
        return parts.any(_americanSpanish.contains) ? 'es-MX' : 'es-ES';
      case 'IN':
        return 'id-ID';
      default:
        for (final locale in supported) {
          if (locale.languageCode.toUpperCase() == parts.first) {
            return locale.toLanguageTag();
          }
        }
        return null;
    }
  }

  static String tag(Locale locale) => match(locale.toLanguageTag()) ?? 'en-US';

  static Locale resolve(String? preference, [List<Locale>? system]) {
    var tag = match(preference);
    if (tag == null) {
      for (final locale in system ?? PlatformDispatcher.instance.locales) {
        tag = match(locale.toLanguageTag());
        if (tag != null) break;
      }
    }
    return supported.firstWhere(
      (locale) => locale.toLanguageTag() == tag,
      orElse: () => const Locale('en', 'US'),
    );
  }
}

extension type const AppLanguage._(String name) implements Object {
  static const system = AppLanguage._('system');
  static final values = List<AppLanguage>.unmodifiable([
    system,
    for (final tag in ClientLocale.names.keys) AppLanguage._(tag),
  ]);

  static AppLanguage parse(Object? value) {
    final tag = value is String ? ClientLocale.match(value) : null;
    return tag == null ? system : AppLanguage._(tag);
  }

  String label(String systemLabel) => ClientLocale.names[name] ?? systemLabel;

  Locale resolve([List<Locale>? preferred]) =>
      ClientLocale.resolve(name, preferred);
}
