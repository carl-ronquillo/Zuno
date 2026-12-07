import 'dart:math' as math;

enum BiologicalSex { male, female, other }

enum ActivityLevel { sedentary, light, moderate, active, veryActive }

enum TrainingGoal { buildMuscle, loseFat, maintain, strength }

final class CaloriePlan {
  const CaloriePlan({
    required this.bmr,
    required this.tdee,
    required this.targetKcal,
    required this.proteinG,
    required this.fatG,
    required this.carbsG,
    required this.activityFactor,
    required this.goalDeltaKcal,
  });

  final int bmr;
  final int tdee;
  final int targetKcal;
  final double proteinG;
  final double fatG;
  final double carbsG;
  final double activityFactor;
  final int goalDeltaKcal;
}

/// Pure Mifflin-St Jeor calorie/macro calculator, US Navy body fat estimate,
/// and incline treadmill walk calorie estimate (docs/spec/01-product.md).
abstract final class CalorieCalculator {
  static double activityMultiplier(ActivityLevel level) {
    return switch (level) {
      ActivityLevel.sedentary => 1.2,
      ActivityLevel.light => 1.375,
      ActivityLevel.moderate => 1.55,
      ActivityLevel.active => 1.725,
      ActivityLevel.veryActive => 1.9,
    };
  }

  static int goalAdjustmentKcal(TrainingGoal goal) {
    return switch (goal) {
      TrainingGoal.loseFat => -400,
      TrainingGoal.maintain => 0,
      TrainingGoal.strength => 150,
      TrainingGoal.buildMuscle => 250,
    };
  }

  static CaloriePlan calculate({
    required double weightKg,
    required double heightCm,
    required int ageYears,
    required BiologicalSex sex,
    required ActivityLevel activity,
    required TrainingGoal goal,
    double proteinPerKg = 2.0,
    double fatPerKg = 0.8,
  }) {
    final sexOffset = switch (sex) {
      BiologicalSex.male => 5.0,
      BiologicalSex.female => -161.0,
      BiologicalSex.other => -78.0,
    };

    final rawBmr =
        (10.0 * weightKg) + (6.25 * heightCm) - (5.0 * ageYears) + sexOffset;
    final bmr = rawBmr.round().clamp(900, 5000);
    final mult = activityMultiplier(activity);
    final tdee = (bmr * mult).round();
    final delta = goalAdjustmentKcal(goal);
    final targetKcal = (tdee + delta).clamp(1200, 6500);

    final clampedProteinPerKg = proteinPerKg.clamp(1.6, 2.2);
    final clampedFatPerKg = math.max(0.6, fatPerKg);

    final proteinG = (weightKg * clampedProteinPerKg).roundToDouble();
    final fatG = (weightKg * clampedFatPerKg).roundToDouble();
    final remainingKcal = math.max(
      0.0,
      targetKcal - (proteinG * 4.0) - (fatG * 9.0),
    );
    final carbsG = (remainingKcal / 4.0).roundToDouble();

    return CaloriePlan(
      bmr: bmr,
      tdee: tdee,
      targetKcal: targetKcal,
      proteinG: proteinG,
      fatG: fatG,
      carbsG: carbsG,
      activityFactor: mult,
      goalDeltaKcal: delta,
    );
  }

  /// US Navy circumference body fat percentage estimate (labeled an estimate).
  /// Returns null when inputs are anatomically invalid for log10.
  static double? usNavyBodyFatPct({
    required BiologicalSex sex,
    required double heightCm,
    required double neckCm,
    required double waistCm,
    double? hipCm,
  }) {
    if (heightCm <= 0 || neckCm <= 0 || waistCm <= 0) return null;
    double log10(double x) => math.log(x) / math.ln10;

    if (sex == BiologicalSex.female) {
      final hip = hipCm ?? 0;
      final sum = waistCm + hip - neckCm;
      if (hip <= 0 || sum <= 0) return null;
      final pct =
          495.0 / (1.29579 - 0.35004 * log10(sum) + 0.22100 * log10(heightCm)) -
          450.0;
      return double.parse(pct.clamp(5.0, 65.0).toStringAsFixed(1));
    }

    final diff = waistCm - neckCm;
    if (diff <= 0) return null;
    final pct =
        495.0 / (1.0324 - 0.19077 * log10(diff) + 0.15456 * log10(heightCm)) -
        450.0;
    return double.parse(pct.clamp(3.0, 60.0).toStringAsFixed(1));
  }

  static double leanMassKg(double weightKg, double bodyFatPct) {
    final bf = bodyFatPct.clamp(2.0, 70.0) / 100.0;
    return double.parse((weightKg * (1.0 - bf)).toStringAsFixed(1));
  }

  /// Optional post-workout incline treadmill walk estimate: MET * weightKg * hours.
  static int estimateInclineWalkKcal({
    required double weightKg,
    required int minutes,
    double met = 6.0,
  }) {
    if (weightKg <= 0 || minutes <= 0) return 0;
    return (met * weightKg * (minutes / 60.0)).round();
  }
}
