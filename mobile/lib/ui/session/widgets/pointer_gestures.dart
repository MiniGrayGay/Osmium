import 'dart:async';
import 'dart:ui';

import 'package:osmium_mobile/core/models/host_status.dart';

/// Keeps a double click on one host spot.
///
/// Windows pairs clicks that land within about 2 px of each other. Where one
/// point covers several host pixels, the slightest movement misses that.
class ClickAligner {
  static const _window = Duration(milliseconds: 500);
  static const _clickSlop = 4.0;
  static const _pressSlop = 2.0;

  ({Offset pos, Offset norm, Duration at})? _last;
  Offset? _press;

  /// Returns where to click: [norm], or the previous click's spot when this one
  /// follows it closely.
  Offset press(Offset pos, Offset norm, Duration at) {
    final last = _last;
    final repeat = last != null &&
        at - last.at <= _window &&
        (pos - last.pos).distance <= _clickSlop;
    _press = pos;
    _last = repeat
        ? (pos: last.pos, norm: last.norm, at: at)
        : (pos: pos, norm: norm, at: at);
    return _last!.norm;
  }

  /// Whether the pointer only trembled since the press and should stay put.
  bool holds(Offset pos) {
    final press = _press;
    if (press == null) return false;
    if ((pos - press).distance <= _pressSlop) return true;
    reset();
    return false;
  }

  void release() => _press = null;

  void reset() {
    _last = null;
    _press = null;
  }
}

enum TapDragMove { none, waiting, start, drag }

enum _TapDragPhase { idle, tapped, touched, dragging }

/// Tap, then touch again and move, as on a Windows touchpad. iPadOS itself only
/// drags with the trackpad pressed in.
///
/// iPadOS does not say when a finger lands or lifts. While one is down it
/// reports about every 8 ms, moving or not, with gaps of up to 100 ms when the
/// finger is perfectly still. Landing starts with a report that does not move.
class TapDrag {
  TapDrag({required this.onEnd});

  /// Called when a started drag is over.
  final VoidCallback onEnd;

  // A tap arrives as a press and release in the same instant, which no physical
  // button does.
  static const _tapLimit = Duration(milliseconds: 20);
  static const _landWindow = Duration(milliseconds: 250);
  // For a second touch that moves before it was seen to land.
  static const _moveWindow = Duration(milliseconds: 350);
  static const _landGap = Duration(milliseconds: 50);
  static const _liftGap = Duration(milliseconds: 180);
  static const _releaseDelay = Duration(milliseconds: 700);
  static const _slop = 2.0;

  var _phase = _TapDragPhase.idle;
  Duration? _pressedAt;
  Duration _seenAt = Duration.zero;
  ({Offset pos, Offset norm, Duration at})? _tap;
  Timer? _releaseTimer;

  /// The tap that led to the drag, on screen and on the host.
  ({Offset pos, Offset norm, Duration at}) get tap => _tap!;

  void press(Duration at) {
    end();
    _pressedAt = at;
  }

  void release(Offset pos, Offset norm, Duration at) {
    _seenAt = at;
    final pressed = _pressedAt;
    if (pressed == null || at - pressed > _tapLimit) return;
    _tap = (pos: pos, norm: norm, at: at);
    _phase = _TapDragPhase.tapped;
  }

  /// A finger is on the trackpad without moving.
  void rest(Duration at) {
    final quiet = at - _seenAt;
    _seenAt = at;
    switch (_phase) {
      case _TapDragPhase.idle:
        break;
      case _TapDragPhase.tapped:
        if (quiet < _landGap) break;
        if (at - _tap!.at <= _landWindow) {
          _phase = _TapDragPhase.touched;
          _expectMore();
        } else {
          end();
        }
      case _TapDragPhase.touched || _TapDragPhase.dragging:
        quiet < _liftGap ? _expectMore() : end();
    }
  }

  TapDragMove move(Offset pos, Duration at) {
    _seenAt = at;
    if (_phase == _TapDragPhase.tapped && at - _tap!.at > _moveWindow) end();
    if (_phase == _TapDragPhase.idle) return TapDragMove.none;
    _expectMore();
    if (_phase == _TapDragPhase.dragging) return TapDragMove.drag;
    if ((pos - _tap!.pos).distance < _slop) {
      _phase = _TapDragPhase.touched;
      return TapDragMove.waiting;
    }
    _phase = _TapDragPhase.dragging;
    return TapDragMove.start;
  }

  void end() {
    _releaseTimer?.cancel();
    final dragging = _phase == _TapDragPhase.dragging;
    _phase = _TapDragPhase.idle;
    if (dragging) onEnd();
  }

  /// Silence from here on means the finger lifted.
  void _expectMore() {
    _releaseTimer?.cancel();
    _releaseTimer = Timer(_releaseDelay, end);
  }
}

/// Plays a trackpad pinch on the host as two fingers moving apart or together.
class TrackpadPinch {
  TrackpadPinch({required this.send});

  final void Function(List<TouchContact> contacts) send;

  // A scroll can report a slight pinch too.
  static const _threshold = 0.05;
  // The host drops contacts it has not heard about for 1.5 s.
  static const _heartbeat = Duration(milliseconds: 250);

  int? _pointer;
  double _from = 1;
  Offset _center = Offset.zero;
  double _reach = 0;
  double _spread = 1;
  Timer? _timer;

  bool get active => _pointer != null;

  /// Takes the pinch's total [scale] so far. It starts around [center], with the
  /// fingers [reach] to either side, both as fractions of the picture.
  void update(
    int pointer,
    double scale, {
    required Offset center,
    required double reach,
  }) {
    if (_pointer == null) {
      if ((scale - 1).abs() < _threshold) return;
      _pointer = pointer;
      _from = scale;
      _reach = reach;
      _center = Offset(center.dx.clamp(reach, 1 - reach), center.dy);
      _spread = 1;
      _send(TouchPhase.down);
      _timer = Timer.periodic(_heartbeat, (_) => _send(TouchPhase.move));
    } else if (pointer == _pointer) {
      _spread = scale / _from;
      _send(TouchPhase.move);
    }
  }

  void end(int pointer) {
    if (pointer == _pointer) stop();
  }

  void stop() {
    if (!active) return;
    _timer?.cancel();
    _send(TouchPhase.up);
    _pointer = null;
  }

  void _send(TouchPhase phase) {
    final dx = _reach * _spread;
    send([
      for (final (id, x) in [(0, _center.dx - dx), (1, _center.dx + dx)])
        TouchContact(id: id, phase: phase, x: x.clamp(0.0, 1.0), y: _center.dy),
    ]);
  }
}
