import 'dart:math' as math;

final class LoggedSetSnapshot {
  const LoggedSetSnapshot({
    required this.weightKg,
    required this.reps,
    this.formBroke = false,
    this.isWarmup = false,
  });

  final double weightKg;
  final int reps;
  final bool formBroke;
  final bool isWarmup;
}

final class SessionLiftSummary {
  const SessionLiftSummary({
    required this.performedAt,
    required this.workingSets,
  });

  final DateTime performedAt;
  final List<LoggedSetSnapshot> workingSets;

  double get bestE1rmKg {
    var best = 0.0;
    for (final s in workingSets) {
      if (s.isWarmup) continue;
      best = math.max(best, ProgressionEngine.epley1Rm(s.weightKg, s.reps));
    }
    return best;
  }
}

final class ProgressionSuggestion {
  const ProgressionSuggestion({
    required this.currentWeightKg,
    required this.suggestedWeightKg,
    required this.targetRepReset,
    required this.headline,
    required this.detail,
  });

  final double currentWeightKg;
  final double suggestedWeightKg;
  final int targetRepReset;
  final String headline;
  final String detail;
}

final class PlateauSignal {
  const PlateauSignal({
    required this.sessionsChecked,
    required this.latestE1rmKg,
    required this.baselineE1rmKg,
    required this.options,
  });

  final int sessionsChecked;
  final double latestE1rmKg;
  final double baselineE1rmKg;
  final List<String> options;
}

/// Pure rule-based double progression, inline set tips, and plateau detection.
abstract final class ProgressionEngine {
  /// Epley estimated 1RM formula.
  static double epley1Rm(double weightKg, int reps) {
    if (weightKg <= 0 || reps <= 0) return 0;
    if (reps == 1) return weightKg;
    return double.parse((weightKg * (1.0 + reps / 30.0)).toStringAsFixed(2));
  }

  /// Standard load increment by equipment (or custom plate weight).
  static double loadIncrementForEquipment(
    String equipment, {
    double? plateWeightKg,
  }) {
    return switch (equipment.toLowerCase()) {
      'dumbbell' => 2.0,
      'barbell' => 2.5,
      'machine' || 'cable' =>
        (plateWeightKg != null && plateWeightKg > 0) ? plateWeightKg : 2.5,
      _ => 2.5,
    };
  }

  /// Double progression check: when every working set hits >= [repMax] with
  /// clean form across 2 consecutive sessions, suggest adding load and
  /// resetting the rep target to [repMin].
  static ProgressionSuggestion? evaluateDoubleProgression({
    required List<SessionLiftSummary> recentSessionsOldestFirst,
    required int repMin,
    required int repMax,
    required String equipment,
    double? plateWeightKg,
  }) {
    if (recentSessionsOldestFirst.length < 2) return null;
    final lastTwo = recentSessionsOldestFirst.sublist(
      recentSessionsOldestFirst.length - 2,
    );

    double topWeight = 0;
    for (final session in lastTwo) {
      final working = session.workingSets.where((s) => !s.isWarmup).toList();
      if (working.isEmpty) return null;
      for (final s in working) {
        if (s.formBroke || s.reps < repMax) {
          return null;
        }
        topWeight = math.max(topWeight, s.weightKg);
      }
    }

    final inc = loadIncrementForEquipment(
      equipment,
      plateWeightKg: plateWeightKg,
    );
    final nextWeight = double.parse((topWeight + inc).toStringAsFixed(2));
    return ProgressionSuggestion(
      currentWeightKg: topWeight,
      suggestedWeightKg: nextWeight,
      targetRepReset: repMin,
      headline: 'Weight has gone light',
      detail:
          'Hit $repMax+ clean reps for 2 straight sessions. Move to ${nextWeight.toStringAsFixed(1)} kg and aim for $repMin clean reps.',
    );
  }

  /// One-line dismissible tip after logging a working set.
  static String inlinePostSetTip({
    required int reps,
    required int repMin,
    required int repMax,
    required bool formBroke,
  }) {
    if (formBroke) {
      return 'Form broke down. Drop weight slightly next set and lock in clean reps.';
    }
    if (reps > repMax) {
      return 'Too light above $repMax reps. Add weight next set.';
    }
    if (reps < repMin) {
      return 'Below target $repMin reps. Trim weight slightly to stay in working range.';
    }
    if (reps == repMax) {
      return 'Top rep target hit cleanly. Match this next workout to move up in weight.';
    }
    return 'Strong set. Stay controlled and aim for one more rep next time.';
  }

  /// Plateau detection: Epley e1RM flat (within +0.5%) or falling across
  /// 3 or more consecutive sessions.
  static PlateauSignal? detectPlateau(
    List<SessionLiftSummary> sessionsOldestFirst,
  ) {
    if (sessionsOldestFirst.length < 3) return null;
    final window = sessionsOldestFirst.sublist(sessionsOldestFirst.length - 3);
    final e1rms = window.map((s) => s.bestE1rmKg).toList();
    if (e1rms.any((v) => v <= 0)) return null;

    final baseline = e1rms.first;
    final latest = e1rms.last;
    final growthRatio = (latest - baseline) / baseline;

    // Require no meaningful upward trend across the 3-session window.
    if (growthRatio > 0.005) return null;

    return PlateauSignal(
      sessionsChecked: window.length,
      latestE1rmKg: latest,
      baselineE1rmKg: baseline,
      options: const <String>[
        'Take a lighter recovery week (use 15% less weight and 1 fewer set per lift)',
        'Change your rep target (for example 8-12 reps to 5-8 or 12-15)',
        'Swap to a similar exercise for 4 to 6 weeks',
        'Check your sleep, daily protein, and total calories',
      ],
    );
  }
}
