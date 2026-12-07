import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';

/// Pure timeline calculations for the Zuno launch sequence (docs/spec/03-design.md).
final class LaunchTimeline {
  LaunchTimeline()
    : scatterVectors = <Offset>[
        for (var i = 0; i < ZunoLogoData.coords.length; i++)
          Offset(math.sin(i * 2.1) * 14.0, -10.0 - (i % 3) * 6.0),
      ];

  static const Duration firstLaunchDuration = Duration(milliseconds: 3800);
  static const Duration repeatLaunchDuration = Duration(milliseconds: 2600);
  static const Duration reduceMotionDuration = Duration(milliseconds: 300);
  static const Duration skipUnlockDelay = Duration(milliseconds: 1200);
  static const String wordmark = 'ZUNO';
  static const String _rollGlyphs = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';

  final List<Offset> scatterVectors;

  LaunchFrame evaluate({
    required double t,
    required ZunoColors colors,
    required bool holdingForBootstrap,
  }) {
    // Normalized segments mapped to the 3.8s spec timeline:
    // 0.000..0.105: faint dot grid fades in (<=6%)
    // 0.105..0.421: scoreboard boot sweeps rows 0..6
    // 0.421..0.605: red dot blinks twice + soft pulse
    // 0.605..0.816: ZUNO digit roll + ONE MORE REP fade in
    // 0.816..1.000: rest fades cleanly ahead of Hero travel
    final gridOpacity =
        interval(t, 0.0, 0.105) * ZunoDotMetrics.maxBackdropOpacity;
    final bootT = interval(t, 0.105, 0.421);
    final pulseT = interval(t, 0.421, 0.605);
    final wordT = interval(t, 0.605, 0.760);
    final taglineOpacity = interval(t, 0.730, 0.830);
    final exitFade = 1.0 - interval(t, 0.860, 1.0) * 0.45;

    final scanLineRow = bootT > 0 && bootT < 1
        ? (bootT * (ZunoLogoData.rows + 1)) - 0.5
        : null;

    return LaunchFrame(
      gridOpacity: gridOpacity * exitFade,
      bootT: bootT,
      scanLineRow: scanLineRow,
      dots: _buildLogoDots(
        colors: colors,
        bootT: bootT,
        pulseT: pulseT,
        holding: holdingForBootstrap,
      ),
      wordmarkText: rollingWordmark(wordT),
      wordmarkOpacity: (wordT > 0 ? 1.0 : 0.0) * exitFade,
      taglineOpacity: taglineOpacity * exitFade,
    );
  }

  List<DotCell> _buildLogoDots({
    required ZunoColors colors,
    required double bootT,
    required double pulseT,
    required bool holding,
  }) {
    if (bootT <= 0.0) {
      return const <DotCell>[];
    }
    final result = <DotCell>[];
    for (var i = 0; i < ZunoLogoData.coords.length; i++) {
      final (col, row) = ZunoLogoData.coords[i];
      final isAccent = ZunoLogoData.isAccentDot(col, row);
      final rowStart = row / ZunoLogoData.rows * 0.72;
      final rowProgress = Curves.easeOutCubic.transform(
        interval(bootT, rowStart, rowStart + 0.28),
      );

      var opacity = rowProgress;
      var diameter = 7.0;
      if (isAccent && (pulseT > 0 || holding)) {
        if (holding) {
          final wave = 0.5 + 0.5 * math.sin(pulseT * math.pi * 2);
          opacity = 0.45 + 0.55 * wave;
          diameter = 7.0 + 1.5 * wave;
        } else if (pulseT < 0.6) {
          final blinkWave = math.sin(pulseT / 0.6 * math.pi * 4);
          opacity = blinkWave >= 0 ? 1.0 : 0.25;
        } else {
          final p = (pulseT - 0.6) / 0.4;
          diameter = 7.0 + 2.5 * math.sin(p * math.pi);
          opacity = 1.0;
        }
      }

      final scatter = scatterVectors[i];
      final remaining = 1.0 - rowProgress;
      result.add(
        DotCell(
          col: col,
          row: row,
          color: isAccent ? colors.accent : colors.text,
          diameter: diameter,
          opacity: opacity,
          dx: scatter.dx * remaining,
          dy: scatter.dy * remaining,
        ),
      );
    }
    return result;
  }

  static String rollingWordmark(double wordT) {
    if (wordT <= 0) {
      return '    ';
    }
    if (wordT >= 1) {
      return wordmark;
    }
    final buffer = StringBuffer();
    for (var i = 0; i < wordmark.length; i++) {
      final settleAt = (i + 1) / wordmark.length;
      if (wordT >= settleAt) {
        buffer.write(wordmark[i]);
      } else {
        final idx = ((wordT * 28).floor() + i * 7) % _rollGlyphs.length;
        buffer.write(_rollGlyphs[idx]);
      }
    }
    return buffer.toString();
  }

  static double interval(double value, double begin, double end) {
    if (value <= begin) {
      return 0.0;
    }
    if (value >= end) {
      return 1.0;
    }
    return (value - begin) / (end - begin);
  }
}

@immutable
final class LaunchFrame {
  const LaunchFrame({
    required this.gridOpacity,
    required this.bootT,
    required this.scanLineRow,
    required this.dots,
    required this.wordmarkText,
    required this.wordmarkOpacity,
    required this.taglineOpacity,
  });

  final double gridOpacity;
  final double bootT;
  final double? scanLineRow;
  final List<DotCell> dots;
  final String wordmarkText;
  final double wordmarkOpacity;
  final double taglineOpacity;
}
