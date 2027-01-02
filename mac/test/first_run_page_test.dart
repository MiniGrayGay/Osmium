import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:osmium_mac/app.dart';
import 'package:osmium_mac/services/storage/settings_repository.dart';
import 'package:osmium_mac/state/app_controller.dart';
import 'package:osmium_mac/ui/settings/server_selection_page.dart';
import 'package:osmium_mac/ui/shell/mac_shell.dart';
import 'package:osmium_network/server_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _Settings extends SettingsRepository {
  String? saved;

  @override
  Future<bool> saveInitialServer(String override) async {
    saved = override;
    return true;
  }
}

void main() {
  // macos_ui keeps the first home it was given, so the page has to change inside it.
  testWidgets('choosing a server on first run opens the main window', (tester) async {
    SharedPreferences.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    final settings = _Settings();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [settingsRepositoryProvider.overrideWithValue(settings)],
        child: const OsmiumMacApp(chooseServer: true),
      ),
    );
    await tester.pump();
    expect(find.byType(MacShell), findsNothing);

    await tester.widget<ServerPicker>(find.byType(ServerPicker)).commit('');
    await tester.pump();

    expect(settings.saved, isNotNull);
    expect(find.byType(ServerSelectionPage), findsNothing);
    expect(find.byType(MacShell), findsOneWidget);
  });
}
