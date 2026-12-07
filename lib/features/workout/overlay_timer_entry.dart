import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/domain/rest_timer_state.dart';

/// Compact draggable Android overlay showing ONLY dot-matrix countdown digits.
/// - Tap: returns to Zuno.
/// - Long press: skips rest.
/// - At 00:00: blinks continuously (opacity 1.0 to 0.35 over 1.6s) until tapped.
final class FloatingOverlayTimerApp extends StatefulWidget {
  const FloatingOverlayTimerApp({super.key});

  @override
  State<FloatingOverlayTimerApp> createState() =>
      _FloatingOverlayTimerAppState();
}

final class _FloatingOverlayTimerAppState extends State<FloatingOverlayTimerApp>
    with SingleTickerProviderStateMixin {
  late final AnimationController _blinkCtrl;
  StreamSubscription<Object?>? _sub;
  Timer? _ticker;
  int _endEpochMs = 0;
  bool _vibrateOnZero = false;
  bool _vibrated = false;

  @override
  void initState() {
    super.initState();
    _blinkCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // 1.6s full reverse cycle
    );
    unawaited(_loadPersistedEnd());
    _sub = FlutterOverlayWindow.overlayListener.listen((data) {
      if (data is int && data > 0) {
        setState(() {
          _endEpochMs = data;
          _vibrated = false;
        });
        _blinkCtrl.stop();
        _blinkCtrl.value = 0;
      }
    });
    _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (!mounted) return;
      final remaining = _remainingSeconds;
      if (_endEpochMs > 0 && remaining <= 0) {
        if (!_blinkCtrl.isAnimating) {
          unawaited(_blinkCtrl.repeat(reverse: true));
        }
        if (_vibrateOnZero && !_vibrated) {
          _vibrated = true;
          unawaited(HapticFeedback.heavyImpact());
        }
      }
      setState(() {});
    });
  }

  Future<void> _loadPersistedEnd() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _endEpochMs = prefs.getInt('zuno.rest_timer.end_ms') ?? 0;
      _vibrateOnZero = prefs.getBool('zuno.rest_timer.vibrate') ?? false;
    });
  }

  int get _remainingSeconds {
    if (_endEpochMs <= 0) return 0;
    final diff = _endEpochMs - DateTime.now().millisecondsSinceEpoch;
    return diff <= 0 ? 0 : (diff / 1000).ceil();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    unawaited(_sub?.cancel() ?? Future<void>.value());
    _blinkCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = _remainingSeconds;
    final isZero = _endEpochMs > 0 && remaining == 0;
    final text = RestTimerState.formatMmSs(remaining);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Material(
        color: Colors.transparent,
        child: GestureDetector(
          onTap: () async {
            await FlutterOverlayWindow.shareData('return_to_app');
            await FlutterOverlayWindow.closeOverlay();
          },
          onLongPress: () async {
            await FlutterOverlayWindow.shareData('skip_rest');
            await FlutterOverlayWindow.closeOverlay();
          },
          child: AnimatedBuilder(
            animation: _blinkCtrl,
            builder: (context, child) {
              final opacity = isZero ? (1.0 - _blinkCtrl.value * 0.65) : 1.0;
              return Opacity(opacity: opacity, child: child);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: ZunoSpacing.s16,
                vertical: ZunoSpacing.s8,
              ),
              decoration: BoxDecoration(
                color: ZunoPalette.obsidian,
                borderRadius: ZunoRadius.mdBorder,
                border: Border.all(
                  color: isZero ? ZunoPalette.racingRed : ZunoPalette.darkLine,
                  width: 1.5,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                text,
                style: ZunoTextStyles.displayLarge(
                  isZero ? ZunoPalette.racingRed : ZunoPalette.iceGrey,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
