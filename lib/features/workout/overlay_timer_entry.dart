import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/domain/rest_timer_state.dart';

/// Draggable Android floating rest timer pill.
/// - Shows full MM:SS countdown, shrinking progress bar, and crisp status label.
/// - At 00:00: flashes high-contrast solid Racing Red <-> Obsidian every 420ms.
/// - Tap: returns directly to Zuno.
/// - Long press: skips rest.
final class FloatingOverlayTimerApp extends StatefulWidget {
  const FloatingOverlayTimerApp({super.key});

  @override
  State<FloatingOverlayTimerApp> createState() =>
      _FloatingOverlayTimerAppState();
}

final class _FloatingOverlayTimerAppState extends State<FloatingOverlayTimerApp> {
  static const MethodChannel _launcherChannel = MethodChannel(
    'com.zuno.zuno/launcher',
  );
  StreamSubscription<Object?>? _sub;
  Timer? _ticker;
  Timer? _blinkTicker;
  int _endEpochMs = 0;
  int _totalDurationSec = 180;
  bool _vibrateOnZero = true;
  bool _vibrated = false;
  bool _flashOn = false;
  DateTime? _lastActionAt;

  @override
  void initState() {
    super.initState();
    unawaited(_initOverlaySync());
    _sub = FlutterOverlayWindow.overlayListener.listen(_onOverlayMessage);
    _ticker = Timer.periodic(const Duration(milliseconds: 200), (_) {
      if (!mounted) return;
      if (_endEpochMs <= 0) {
        unawaited(_loadPersistedEnd());
      }
      final remaining = _remainingSeconds;
      if (_endEpochMs > 0 && remaining <= 0) {
        _ensureBlinking();
        if (_vibrateOnZero && !_vibrated) {
          _vibrated = true;
          unawaited(_pulseAlertVibration());
        }
      } else {
        _stopBlinking();
      }
      setState(() {});
    });
  }

  Future<void> _initOverlaySync() async {
    await _loadPersistedEnd();
    try {
      await FlutterOverlayWindow.shareData('overlay_ready');
    } catch (_) {}
  }

  void _onOverlayMessage(Object? data) {
    if (!mounted) return;
    if (data is Map<Object?, Object?>) {
      final endMs = (data['endMs'] as num?)?.toInt() ?? 0;
      final totalSec = (data['totalSec'] as num?)?.toInt();
      final vibrate = data['vibrate'] as bool?;
      if (endMs > 0) {
        setState(() {
          _endEpochMs = endMs;
          if (totalSec != null && totalSec > 0) _totalDurationSec = totalSec;
          if (vibrate != null) _vibrateOnZero = vibrate;
          _vibrated = false;
        });
        if (_remainingSeconds > 0) _stopBlinking();
      }
    } else if (data is int && data > 0) {
      setState(() {
        _endEpochMs = data;
        _vibrated = false;
      });
      if (_remainingSeconds > 0) _stopBlinking();
    }
  }

  void _ensureBlinking() {
    if (_blinkTicker != null) return;
    _flashOn = true;
    _blinkTicker = Timer.periodic(const Duration(milliseconds: 420), (_) {
      if (!mounted) return;
      setState(() => _flashOn = !_flashOn);
    });
  }

  void _stopBlinking() {
    if (_blinkTicker == null) return;
    _blinkTicker?.cancel();
    _blinkTicker = null;
    _flashOn = false;
  }

  Future<void> _pulseAlertVibration() async {
    await HapticFeedback.heavyImpact();
    await Future<void>.delayed(const Duration(milliseconds: 220));
    if (mounted) {
      await HapticFeedback.heavyImpact();
    }
  }

  Future<void> _loadPersistedEnd() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    if (!mounted) return;
    final endMs = prefs.getInt('zuno.rest_timer.end_ms') ?? 0;
    final dur = prefs.getInt('zuno.rest_timer.duration_sec') ?? 180;
    final vib = prefs.getBool('zuno.rest_timer.vibrate') ?? true;
    if (endMs > 0) {
      setState(() {
        _endEpochMs = endMs;
        _totalDurationSec = dur > 0 ? dur : 180;
        _vibrateOnZero = vib;
      });
    }
  }

  int get _remainingSeconds {
    if (_endEpochMs <= 0) return 0;
    final diff = _endEpochMs - DateTime.now().millisecondsSinceEpoch;
    return diff <= 0 ? 0 : (diff / 1000).ceil();
  }

  double get _progress {
    if (_endEpochMs <= 0 || _totalDurationSec <= 0) return 0;
    final diffMs = _endEpochMs - DateTime.now().millisecondsSinceEpoch;
    if (diffMs <= 0) return 0;
    return (diffMs / (_totalDurationSec * 1000)).clamp(0.0, 1.0);
  }

  bool _isDebounced() {
    final now = DateTime.now();
    if (_lastActionAt != null &&
        now.difference(_lastActionAt!) < const Duration(milliseconds: 450)) {
      return true;
    }
    _lastActionAt = now;
    return false;
  }

  Future<void> _returnToApp() async {
    if (_isDebounced()) return;
    // Invoke native launcher directly from the active overlay engine so tapping
    // ALWAYS opens Zuno immediately whether counting down or flashing at 00:00!
    try {
      await _launcherChannel.invokeMethod<bool>('bringToForeground');
    } catch (_) {}
    try {
      await FlutterOverlayWindow.shareData('return_to_app');
      await Future<void>.delayed(const Duration(milliseconds: 90));
    } catch (_) {}
    try {
      await FlutterOverlayWindow.closeOverlay();
    } catch (_) {}
  }

  Future<void> _skipRest() async {
    if (_isDebounced()) return;
    await HapticFeedback.mediumImpact();
    try {
      await FlutterOverlayWindow.shareData('skip_rest');
      await Future<void>.delayed(const Duration(milliseconds: 90));
    } catch (_) {}
    try {
      await FlutterOverlayWindow.closeOverlay();
    } catch (_) {}
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _blinkTicker?.cancel();
    unawaited(_sub?.cancel() ?? Future<void>.value());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = _remainingSeconds;
    final isZero = _endEpochMs > 0 && remaining == 0;
    final text = RestTimerState.formatMmSs(remaining);

    final bgColor = isZero
        ? (_flashOn ? ZunoPalette.racingRed : ZunoPalette.obsidian)
        : const Color(0xF212141A);
    final borderColor = isZero
        ? (_flashOn ? Colors.white : ZunoPalette.racingRed)
        : ZunoPalette.racingRed.withValues(alpha: 0.72);
    final digitColor = isZero
        ? (_flashOn ? Colors.white : ZunoPalette.racingRed)
        : ZunoPalette.iceGrey;
    final captionColor = isZero
        ? (_flashOn ? Colors.white : ZunoPalette.racingRed)
        : ZunoPalette.iceGrey.withValues(alpha: 0.72);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Material(
        color: Colors.transparent,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _returnToApp,
          onLongPress: _skipRest,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            margin: const EdgeInsets.all(4),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: borderColor,
                width: isZero ? 2.5 : 1.5,
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: isZero
                      ? ZunoPalette.racingRed.withValues(
                          alpha: _flashOn ? 0.65 : 0.25,
                        )
                      : Colors.black.withValues(alpha: 0.45),
                  blurRadius: isZero ? 14 : 10,
                  spreadRadius: isZero ? 1 : 0,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: isZero
                            ? (_flashOn ? Colors.white : ZunoPalette.racingRed)
                            : ZunoPalette.racingRed,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          isZero ? 'TIME UP • TAP' : 'REST TIMER',
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            color: captionColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      text,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                        color: digitColor,
                        fontFeatures: const <FontFeature>[
                          FontFeature.tabularFigures(),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: SizedBox(
                    height: 4,
                    width: double.infinity,
                    child: LinearProgressIndicator(
                      value: isZero ? 1.0 : _progress,
                      backgroundColor: Colors.white.withValues(alpha: 0.14),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        isZero
                            ? (_flashOn ? Colors.white : ZunoPalette.racingRed)
                            : ZunoPalette.racingRed,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
