import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:macos_ui/macos_ui.dart';
import 'package:osmium_mac/core/strings.dart';
import 'package:osmium_mac/services/engine/platform_bridge.dart';
import 'package:osmium_mac/services/session/aux_channel.dart';
import 'package:osmium_mac/services/session/session_clipboard.dart';
import 'package:osmium_mac/ui/session/clipboard_session_status.dart';

void main() {
  for (final locale in const [
    Locale('zh', 'CN'),
    Locale('en', 'US'),
    Locale('zh', 'HK'),
  ]) {
    testWidgets(
      'ClipboardSessionStatus localizes pending, paused and disabled states in $locale',
      (tester) async {
        final previous = ClientLocale.resolve(appLanguageTag);
        addTearDown(() => setAppLocale(previous));
        setAppLocale(locale);
        final aux = AuxTransferChannel(sendRaw: (_) => true);
        final clipboard = SessionClipboard(
          platform: PlatformBridge(),
          channel: aux,
          canShare: () => true,
          canWatch: () => false,
        );

        Widget buildWidget({required bool syncEnabled, required bool paused}) {
          return MacosApp(
            locale: locale,
            supportedLocales: ClientLocale.supported,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: MacosWindow(
              child: Center(
                child: ClipboardSessionStatus(
                  clipboard: clipboard,
                  paused: paused,
                  syncEnabled: syncEnabled,
                  chooseFileDestination: () async => null,
                ),
              ),
            ),
          );
        }

        try {
          await tester.pumpWidget(
            buildWidget(syncEnabled: true, paused: false),
          );
          final labels = AppLocalizations.of(
            tester.element(find.byType(ClipboardSessionStatus)),
          );
          expect(find.text(labels.clipboardSyncPending), findsOneWidget);

          await tester.pumpWidget(buildWidget(syncEnabled: true, paused: true));
          expect(find.text(labels.clipboardSyncPaused), findsOneWidget);

          await tester.pumpWidget(
            buildWidget(syncEnabled: false, paused: false),
          );
          expect(find.text(labels.clipboardSyncDisabled), findsOneWidget);
        } finally {
          clipboard.dispose();
          aux.dispose();
        }
      },
    );
  }
}
