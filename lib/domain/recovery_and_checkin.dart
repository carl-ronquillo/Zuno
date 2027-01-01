import 'package:zuno/domain/calorie_calculator.dart';

final class MuscleRecoveryStatus {
  const MuscleRecoveryStatus({
    required this.muscle,
    required this.recoveryPct,
    required this.hoursRemaining,
    required this.hardSetsLastSession,
  });

  final String muscle;
  final int recoveryPct;
  final int hoursRemaining;
  final int hardSetsLastSession;

  String get label {
    if (recoveryPct >= 90) return 'FRESH';
    if (recoveryPct >= 60) return 'RECOVERING';
    return 'FATIGUED';
  }
}

final class WeeklyCheckinInput {
  const WeeklyCheckinInput({
    required this.goal,
    required this.weeklyWeightsOldestFirst,
    required this.adherencePct,
    required this.avgCaloriesKcal,
    required this.targetCaloriesKcal,
    required this.sleepScore,
    required this.sorenessScore,
  });

  final TrainingGoal goal;
  final List<double> weeklyWeightsOldestFirst;
  final int adherencePct;
  final int avgCaloriesKcal;
  final int targetCaloriesKcal;
  final int sleepScore;
  final int sorenessScore;
}

/// Pure muscle recovery estimator, weekly volume balance, and check-in rules.
abstract final class RecoveryAndCheckinEngine {
  static const Map<String, double> baseRecoveryHours = <String, double>{
    'quads': 64,
    'hamstrings': 64,
    'glutes': 56,
    'back': 56,
    'chest': 48,
    'shoulders': 36,
    'biceps': 30,
    'triceps': 32,
    'calves': 28,
    'abs': 24,
    'forearms': 24,
  };

  /// Estimates recovery percentage (0..100) from hard sets and elapsed hours.
  /// Always labeled an estimate in UI.
  static MuscleRecoveryStatus estimateMuscleRecovery({
    required String muscle,
    required int hardSets,
    required double hoursSinceSession,
  }) {
    if (hardSets <= 0) {
      return MuscleRecoveryStatus(
        muscle: muscle,
        recoveryPct: 100,
        hoursRemaining: 0,
        hardSetsLastSession: 0,
      );
    }
    final base = baseRecoveryHours[muscle.toLowerCase()] ?? 48.0;
    // Scale recovery window between 0.75x (low volume) and 1.35x (high volume).
    final volumeScale = (0.75 + (hardSets * 0.06)).clamp(0.75, 1.35);
    final totalNeededHours = (base * volumeScale).clamp(24.0, 72.0);
    final ratio = (hoursSinceSession / totalNeededHours).clamp(0.0, 1.0);
    final pct = (ratio * 100).round();
    final remaining = (totalNeededHours - hoursSinceSession).ceil().clamp(
      0,
      72,
    );
    return MuscleRecoveryStatus(
      muscle: muscle,
      recoveryPct: pct,
      hoursRemaining: remaining,
      hardSetsLastSession: hardSets,
    );
  }

  /// Push-to-pull weekly set ratio (chest + shoulders + triceps vs back + biceps).
  static double pushToPullRatio(Map<String, int> weeklySetsByMuscle) {
    final push =
        (weeklySetsByMuscle['chest'] ?? 0) +
        (weeklySetsByMuscle['shoulders'] ?? 0) +
        (weeklySetsByMuscle['triceps'] ?? 0);
    final pull =
        (weeklySetsByMuscle['back'] ?? 0) + (weeklySetsByMuscle['biceps'] ?? 0);
    if (pull == 0) return push > 0 ? 2.0 : 1.0;
    return double.parse((push / pull).toStringAsFixed(2));
  }

  /// Generates specific, number-backed weekly check-in tips from code.
  static List<String> evaluateWeeklyCheckin(WeeklyCheckinInput input) {
    final tips = <String>[];
    final weights = input.weeklyWeightsOldestFirst;

    if (weights.length >= 2) {
      final prev = weights[weights.length - 2];
      final curr = weights.last;
      final pctChange = prev > 0 ? ((curr - prev) / prev) * 100.0 : 0.0;

      // Check 3-week stall if available.
      final flatThreeWeeks =
          weights.length >= 3 &&
          (weights.last - weights[weights.length - 3]).abs() <= 0.25;

      if (input.goal == TrainingGoal.loseFat) {
        if (flatThreeWeeks) {
          tips.add(
            'Body weight flat for 3 weeks while cutting. Cut 150 kcal or add a 15 minute incline walk on rest days.',
          );
        } else if (pctChange < -1.0) {
          tips.add(
            'Weight dropped ${pctChange.abs().toStringAsFixed(2)}% this week (above the 0.5 to 1.0% cut rate). Add 150 kcal to protect muscle mass.',
          );
        } else if (pctChange <= -0.5 && pctChange >= -1.0) {
          tips.add(
            'Cutting right on target (${pctChange.toStringAsFixed(2)}%/wk). Keep up the good work.',
          );
        } else if (pctChange > 0.1) {
          tips.add(
            'Weight trended up while cutting. Check tracking accuracy and trim 150 to 200 kcal.',
          );
        }
      } else if (input.goal == TrainingGoal.buildMuscle) {
        if (pctChange > 0.5) {
          tips.add(
            'Gained ${pctChange.toStringAsFixed(2)}% this week (above the 0.25 to 0.5% lean gain target). Trim 150 kcal to curb excess fat.',
          );
        } else if (pctChange >= 0.25 && pctChange <= 0.5) {
          tips.add(
            'Lean gain rate is dialed in (+${pctChange.toStringAsFixed(2)}%/wk). Keep up the good work.',
          );
        } else if (flatThreeWeeks) {
          tips.add(
            'Body weight flat for 3 weeks while building muscle. Add 150 to 200 kcal daily.',
          );
        }
      }
    }

    if (input.goal == TrainingGoal.loseFat &&
        input.avgCaloriesKcal > input.targetCaloriesKcal + 150) {
      tips.add(
        'Your daily calories (${input.avgCaloriesKcal}) ran above your goal (${input.targetCaloriesKcal}). Try slightly smaller dinner or snack portions.',
      );
    }

    if (input.sleepScore <= 2 || input.sorenessScore >= 4) {
      tips.add(
        'Your body looks a bit worn down (sleep ${input.sleepScore}/5, soreness ${input.sorenessScore}/5). Keep weights steady or trim 1 set on smaller lifts this week.',
      );
    }

    if (input.adherencePct < 75) {
      tips.add(
        'You hit ${input.adherencePct}% of your plan this week. Before changing your food goals or workout sets, focus on staying more consistent.',
      );
    }

    if (tips.isEmpty) {
      tips.add(
        'Your progress and consistency are right on track. Keep up the great work.',
      );
    }
    return tips;
  }

  /// Counts consecutive calendar weeks (Monday-Sunday) with at least one
  /// completed workout, starting from this week (or last week if this week
  /// hasn't been trained yet).
  static int computeActiveWeekStreak(
    List<DateTime> completedDates, {
    DateTime? now,
  }) {
    if (completedDates.isEmpty) return 0;
    final ref = now ?? DateTime.now();
    DateTime mondayOf(DateTime d) {
      final dateOnly = DateTime(d.year, d.month, d.day);
      return dateOnly.subtract(Duration(days: dateOnly.weekday - 1));
    }

    final trainedWeeks = <DateTime>{
      for (final d in completedDates) mondayOf(d),
    };
    var cursor = mondayOf(ref);
    if (!trainedWeeks.contains(cursor)) {
      cursor = cursor.subtract(const Duration(days: 7));
      if (!trainedWeeks.contains(cursor)) return 0;
    }

    var streak = 0;
    while (trainedWeeks.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 7));
    }
    return streak;
  }
}
