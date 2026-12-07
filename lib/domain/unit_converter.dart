/// Supported weight display units. Kilograms are always stored internally.
enum WeightUnit { kg, lbs, plates }

abstract final class UnitConverter {
  static const double lbsPerKg = 2.20462262185;

  static WeightUnit parseUnit(String raw) {
    return switch (raw) {
      'lbs' => WeightUnit.lbs,
      'plates' => WeightUnit.plates,
      _ => WeightUnit.kg,
    };
  }

  static String unitCode(WeightUnit unit) {
    return switch (unit) {
      WeightUnit.kg => 'kg',
      WeightUnit.lbs => 'lbs',
      WeightUnit.plates => 'plates',
    };
  }

  static double kgToDisplay(
    double kg,
    WeightUnit unit, {
    double plateWeightKg = 5.0,
  }) {
    final safePlate = plateWeightKg <= 0 ? 5.0 : plateWeightKg;
    return switch (unit) {
      WeightUnit.kg => kg,
      WeightUnit.lbs => kg * lbsPerKg,
      WeightUnit.plates => kg / safePlate,
    };
  }

  static double displayToKg(
    double displayValue,
    WeightUnit unit, {
    double plateWeightKg = 5.0,
  }) {
    final safePlate = plateWeightKg <= 0 ? 5.0 : plateWeightKg;
    return switch (unit) {
      WeightUnit.kg => displayValue,
      WeightUnit.lbs => displayValue / lbsPerKg,
      WeightUnit.plates => displayValue * safePlate,
    };
  }

  static double roundToStep(double value, double step) {
    if (step <= 0) return value;
    return (value / step).round() * step;
  }

  static String formatWeight(
    double kg,
    WeightUnit unit, {
    double plateWeightKg = 5.0,
  }) {
    final v = kgToDisplay(kg, unit, plateWeightKg: plateWeightKg);
    final formatted = v == v.roundToDouble()
        ? v.toStringAsFixed(0)
        : v.toStringAsFixed(1);
    return '$formatted ${unitCode(unit)}';
  }
}
