import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/domain/rest_timer_state.dart';

const String _kTimerEndMsKey = 'zuno.rest_timer.end_ms';
const String _kTimerDurationKey = 'zuno.rest_timer.duration_sec';
const String _kTimerVibrateKey = 'zuno.rest_timer.vibrate';

final restTimerProvider = NotifierProvider<RestTimerController, RestTimerState>(
  RestTimerController.new,
);

/// Manages timestamp-based rest countdown, Android floating overlay lifecycle,
/// and ongoing notification fallback if overlay permission is denied.
final class RestTimerController extends Notifier<RestTimerState> {
  static const MethodChannel _launcherChannel = MethodChannel(
    'com.zuno.zuno/launcher',
  );
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  StreamSubscription<Object?>? _overlaySub;
  bool _notificationsReady = false;
  bool _vibrateOnZero = true;

  @override
  RestTimerState build() {
    unawaited(_restorePersisted());
    if (Platform.isAndroid) {
      _overlaySub = FlutterOverlayWindow.overlayListener.listen((event) {
        if (event == 'overlay_ready') {
          unawaited(_pushStateToOverlay());
        } else if (event == 'skip_rest') {
          unawaited(skip());
        } else if (event == 'return_to_app') {
          unawaited(_handleReturnFromOverlay());
        }
      });
      ref.onDispose(() {
        unawaited(_overlaySub?.cancel() ?? Future<void>.value());
      });
    }
    return const RestTimerState.idle();
  }

  Future<void> _restorePersisted() async {
    final prefs = await SharedPreferences.getInstance();
    final endMs = prefs.getInt(_kTimerEndMsKey) ?? 0;
    final dur = prefs.getInt(_kTimerDurationKey) ?? 180;
    _vibrateOnZero = prefs.getBool(_kTimerVibrateKey) ?? true;
    if (endMs > DateTime.now().millisecondsSinceEpoch) {
      state = RestTimerState(
        isActive: true,
        totalDurationSec: dur,
        endEpochMs: endMs,
      );
    }
  }

  Future<void> _pushStateToOverlay() async {
    if (!Platform.isAndroid || !state.isActive || state.endEpochMs <= 0) return;
    try {
      await FlutterOverlayWindow.shareData(<String, Object>{
        'endMs': state.endEpochMs,
        'totalSec': state.totalDurationSec,
        'vibrate': _vibrateOnZero,
      });
    } catch (_) {}
  }

  Future<void> bringAppToForeground() async {
    if (!Platform.isAndroid) return;
    try {
      await _launcherChannel.invokeMethod<bool>('bringToForeground');
    } catch (_) {}
  }

  Future<void> _handleReturnFromOverlay() async {
    await bringAppToForeground();
    if (state.isActive && state.remainingSeconds(DateTime.now()) == 0) {
      await skip();
    } else {
      await hideOverlay();
    }
  }

  Future<void> setVibrateOnZero(bool enabled) async {
    _vibrateOnZero = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kTimerVibrateKey, enabled);
  }

  Future<void> start({
    required int durationSec,
    String? exerciseSlug,
    String? exerciseName,
  }) async {
    final next = RestTimerState.start(
      durationSec: durationSec,
      now: DateTime.now(),
      exerciseSlug: exerciseSlug,
      exerciseName: exerciseName,
    );
    state = next;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kTimerEndMsKey, next.endEpochMs);
    await prefs.setInt(_kTimerDurationKey, next.totalDurationSec);
    await prefs.setBool(_kTimerVibrateKey, _vibrateOnZero);
    if (Platform.isAndroid && await FlutterOverlayWindow.isActive()) {
      await _pushStateToOverlay();
    }
  }

  Future<void> adjust(int deltaSeconds) async {
    final next = state.adjust(deltaSeconds, DateTime.now());
    state = next;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kTimerEndMsKey, next.endEpochMs);
    await prefs.setInt(_kTimerDurationKey, next.totalDurationSec);
    if (Platform.isAndroid && await FlutterOverlayWindow.isActive()) {
      await _pushStateToOverlay();
    }
  }

  Future<void> skip() async {
    state = const RestTimerState.idle();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kTimerEndMsKey);
    await hideOverlay();
    await _cancelFallbackNotification();
  }

  Future<bool> hasOverlayPermission() async {
    if (!Platform.isAndroid) return false;
    try {
      return await FlutterOverlayWindow.isPermissionGranted();
    } catch (_) {
      return false;
    }
  }

  Future<bool> requestOverlayPermission() async {
    if (!Platform.isAndroid) return false;
    try {
      return (await FlutterOverlayWindow.requestPermission()) ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Called when app goes to background during an active rest timer.
  Future<void> onAppBackgrounded() async {
    if (!state.isActive || state.endEpochMs <= 0 || !Platform.isAndroid) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kTimerEndMsKey, state.endEpochMs);
    await prefs.setInt(_kTimerDurationKey, state.totalDurationSec);
    await prefs.setBool(_kTimerVibrateKey, _vibrateOnZero);

    final granted = await hasOverlayPermission();
    if (granted) {
      final alreadyActive = await FlutterOverlayWindow.isActive();
      if (!alreadyActive) {
        await FlutterOverlayWindow.showOverlay(
          height: 196,
          width: 460,
          alignment: OverlayAlignment.topRight,
          enableDrag: true,
          overlayTitle: 'Zuno Rest Timer',
          overlayContent: 'Tap to return to Zuno. Long press to skip.',
          flag: OverlayFlag.defaultFlag,
          positionGravity: PositionGravity.auto,
        );
      }
      await _pushStateToOverlay();
      // Re-push once the overlay Flutter isolate finishes booting.
      unawaited(
        Future<void>.delayed(
          const Duration(milliseconds: 450),
          _pushStateToOverlay,
        ),
      );
    } else {
      await _showFallbackNotification();
    }
  }

  Future<void> hideOverlay() async {
    if (!Platform.isAndroid) return;
    try {
      if (await FlutterOverlayWindow.isActive()) {
        await FlutterOverlayWindow.closeOverlay();
      }
    } catch (_) {}
    await _cancelFallbackNotification();
  }

  Future<void> notifyZeroIfNeeded() async {
    if (_vibrateOnZero) {
      await HapticFeedback.heavyImpact();
    }
  }

  Future<void> _showFallbackNotification() async {
    if (!Platform.isAndroid) return;
    if (!_notificationsReady) {
      const initSettings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      );
      await _notifications.initialize(settings: initSettings);
      _notificationsReady = true;
    }
    final remaining = state.remainingSeconds(DateTime.now());
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'zuno_rest_timer',
        'Rest Timer',
        channelDescription: 'Ongoing countdown when overlay permission is off.',
        ongoing: true,
        silent: true,
        importance: Importance.low,
        priority: Priority.low,
      ),
    );
    await _notifications.show(
      id: 4101,
      title: 'Zuno Rest Timer',
      body: 'Rest remaining: ${RestTimerState.formatMmSs(remaining)}',
      notificationDetails: details,
    );
  }

  Future<void> _cancelFallbackNotification() async {
    if (!Platform.isAndroid || !_notificationsReady) return;
    await _notifications.cancel(id: 4101);
  }
}
