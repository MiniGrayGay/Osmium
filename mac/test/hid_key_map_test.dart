import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:osmium_mac/core/constants/osmium_constants.dart';
import 'package:osmium_mac/core/input/hid_key_map.dart';
import 'package:osmium_mac/core/models/host_status.dart';
import 'package:osmium_mac/core/models/osmium_settings.dart';
import 'package:osmium_mac/services/engine/osmium_engine.dart';
import 'package:osmium_mac/services/engine/platform_bridge.dart';
import 'package:osmium_mac/services/session/remote_session_controller.dart';
import 'package:osmium_mac/services/signaling/signaling_client.dart';

/// Like the native engine, drops the release of a key that is not held.
class _Engine implements OsmiumEngine {
  final held = <int>{};

  @override
  void sendKey(
    Pointer<Void>? session, {
    required int vk,
    required int scan,
    required bool isDown,
    bool isExtended = false,
  }) => isDown ? held.add(vk) : held.remove(vk);

  @override
  void releaseHeldInput(Pointer<Void>? session, {required bool includeKeys}) =>
      held.clear();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Platform implements PlatformBridge {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Signaling implements SignalingClient {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  List<(int, bool)?> modifiers(
    String host,
    CommandKeyMapping setting, {
    bool macKeyboard = true,
  }) => [
    for (final usage in [
      HidKeyMap.leftGui,
      HidKeyMap.rightGui,
      HidKeyMap.leftCtrl,
      HidKeyMap.rightCtrl,
    ])
      switch (HidKeyMap.lookup(
        usage,
        command: HidKeyMap.mappingFor(host, setting, macKeyboard: macKeyboard),
      )) {
        WinKeySpec(:final vk, :final isExtended) => (vk, isExtended),
        null => null,
      },
  ];
  // Left and right Command, then left and right Control.
  final unchanged = [
    (0x5B, true),
    (0x5C, true),
    (WinKeys.lCtrl.vk, WinKeys.lCtrl.isExtended),
    (WinKeys.rCtrl.vk, WinKeys.rCtrl.isExtended),
  ];
  final swapped = [unchanged[2], unchanged[3], unchanged[0], unchanged[1]];

  test('a Mac controlling a Mac keeps Command and Control', () {
    for (final setting in CommandKeyMapping.values) {
      expect(modifiers('macos', setting), unchanged);
    }
  });

  test('the setting applies to other hosts and to a Linux client', () {
    for (final host in ['windows', 'linux', '']) {
      expect(modifiers(host, CommandKeyMapping.ctrl), swapped);
      expect(modifiers(host, CommandKeyMapping.win), unchanged);
    }
    expect(modifiers('macos', CommandKeyMapping.ctrl, macKeyboard: false), swapped);
  });

  test('a key held while the host reports its platform is released as pressed', () {
    final engine = _Engine();
    final session = RemoteSessionController(
      engine: engine,
      platformBridge: _Platform(),
      signaling: _Signaling(),
      initialSettings: const OsmiumSettings(),
    );
    final handle = Pointer<Void>.fromAddress(1);
    void platform(String name) =>
        session.debugSetHost(handle, HostSessionStatusDto(platform: name));
    void command(bool down) => session.sendHidKey(HidKeyMap.leftGui, down);
    // A Linux client keeps following the setting.
    final onMac = Platform.isMacOS ? WinKeys.lWin.vk : WinKeys.lCtrl.vk;

    platform('');
    command(true);
    expect(engine.held, {WinKeys.lCtrl.vk});
    platform('macos');
    command(true);
    expect(engine.held, {WinKeys.lCtrl.vk});
    command(false);
    expect(engine.held, isEmpty);
    command(true);
    expect(engine.held, {onMac});
    command(false);

    platform('');
    command(true);
    platform('macos');
    session.releaseHeldInput();
    command(true);
    expect(engine.held, {onMac});
    session.setSessionVisible(false);
    expect(engine.held, isEmpty);
    command(true);
    expect(engine.held, isEmpty);
  });

  test('system shortcuts and Flutter release the same physical key', () {
    final engine = _Engine();
    final session = RemoteSessionController(
      engine: engine,
      platformBridge: _Platform(),
      signaling: _Signaling(),
      initialSettings: const OsmiumSettings(),
    );
    session.debugSetHost(
      Pointer<Void>.fromAddress(1),
      const HostSessionStatusDto(platform: 'macos'),
    );
    for (final (down, up) in [(0x70052, 0x52), (0x52, 0x70052)]) {
      session.sendHidKey(down, true);
      expect(engine.held, {WinKeys.arrowUp.vk});
      session.sendHidKey(up, false);
      expect(engine.held, isEmpty);
    }

    session.sendHidKey(0x70028, true);
    session.sendHidKey(0x70058, true);
    session.sendHidKey(0x70028, false);
    expect(engine.held, {0x0D});
    session.sendHidKey(0x70058, false);
    expect(engine.held, isEmpty);
  });
}
