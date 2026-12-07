import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Motion durations, curves, and route transitions from docs/spec/03-design.md.
abstract final class ZunoMotion {
  static const Duration instant = Duration(milliseconds: 90);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration base = Duration(milliseconds: 240);
  static const Duration slow = Duration(milliseconds: 400);
  static const Duration heroTravel = Duration(milliseconds: 500);
  static const Duration prBurst = Duration(milliseconds: 600);
  static const Duration staggerStep = Duration(milliseconds: 30);
  static const int maxStaggerItems = 6;

  static const Curve curveIn = Curves.easeOutCubic;
  static const Curve curveOut = Curves.easeInCubic;
  static const Curve curveHero = Curves.easeInOutCubic;

  /// One shared spring definition for bottom sheets.
  static const SpringDescription sheetSpring = SpringDescription(
    mass: 1.0,
    stiffness: 360.0,
    damping: 28.0,
  );

  /// Page change slide distance in logical pixels.
  static const double pageSlideDp = 8;

  /// Pressed button scale factor.
  static const double pressedScale = 0.98;

  /// Set-done confirmation pulse scale.
  static const double setDonePulseScale = 1.03;

  /// Respects the platform "Remove animations" / reduce-motion preference.
  static bool reduceMotionOf(BuildContext context) {
    return MediaQuery.disableAnimationsOf(context);
  }

  /// Standard Zuno page change: fade plus 8dp slide over 240ms.
  static CustomTransitionPage<T> buildPage<T>({
    required LocalKey key,
    required Widget child,
    Duration transitionDuration = base,
  }) {
    return CustomTransitionPage<T>(
      key: key,
      transitionDuration: transitionDuration,
      reverseTransitionDuration: fast,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        if (reduceMotionOf(context)) {
          return FadeTransition(opacity: animation, child: child);
        }
        final curved = CurvedAnimation(
          parent: animation,
          curve: curveIn,
          reverseCurve: curveOut,
        );
        return FadeTransition(
          opacity: curved,
          child: AnimatedBuilder(
            animation: curved,
            builder: (context, inner) {
              final dy = (1.0 - curved.value) * pageSlideDp;
              return Transform.translate(offset: Offset(0, dy), child: inner);
            },
            child: child,
          ),
        );
      },
    );
  }
}
