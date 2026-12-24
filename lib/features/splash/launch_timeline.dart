import 'package:flutter/widgets.dart';

/// Pure timing & easing helpers for Zuno's Expanding Hero Reveal splash.
final class LaunchTimeline {
  static const Duration firstLaunchDuration = Duration(milliseconds: 2250);
  static const Duration repeatLaunchDuration = Duration(milliseconds: 1450);
  static const Duration reduceMotionDuration = Duration(milliseconds: 280);
  static const Duration skipUnlockDelay = Duration(milliseconds: 850);
  static const String wordmark = 'ZUNO';

  /// Evaluates normalized progress [0..1] inside sub-window [begin..end].
  static double interval(double value, double begin, double end) {
    if (value <= begin) return 0.0;
    if (value >= end) return 1.0;
    return (value - begin) / (end - begin);
  }

  /// Evaluates an eased curve inside [begin..end].
  static double curved(double value, double begin, double end, Curve curve) {
    return curve.transform(interval(value, begin, end));
  }
}
