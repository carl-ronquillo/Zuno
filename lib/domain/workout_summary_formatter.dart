/// Pure formatting helpers for post-workout summaries and share text.
library;

final class WorkoutSummaryFormatter {
  const WorkoutSummaryFormatter._();

  /// Formats workout duration cleanly (`< 1 min`, `42 min`, `1h 15m`, `2h`).
  static String formatDuration(int durationSec) {
    if (durationSec <= 0) return '< 1 min';
    if (durationSec < 60) return '< 1 min';
    final totalMin = (durationSec / 60).round();
    if (totalMin < 60) return '$totalMin min';
    final hours = totalMin ~/ 60;
    final remMin = totalMin % 60;
    return remMin == 0 ? '${hours}h' : '${hours}h ${remMin}m';
  }

  /// Formats lifted weight with clean thousands commas (e.g. `4,820 kg`).
  static String formatWeightKg(double kg) {
    final rounded = kg.round();
    final digits = rounded.abs().toString();
    final buf = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final remaining = digits.length - i;
      if (i > 0 && remaining % 3 == 0) buf.write(',');
      buf.write(digits[i]);
    }
    return '${rounded < 0 ? '-' : ''}$buf kg';
  }

  /// Builds a concise, concrete gym summary string for sharing after a workout.
  static String buildShareText({
    required String title,
    required double totalVolumeKg,
    required int completedSets,
    required int prCount,
    required int durationSec,
  }) {
    final cleanTitle = title.trim().isEmpty ? 'Workout' : title.trim();
    final parts = <String>[
      formatWeightKg(totalVolumeKg),
      '$completedSets ${completedSets == 1 ? 'set' : 'sets'}',
      formatDuration(durationSec),
      if (prCount > 0) '$prCount new ${prCount == 1 ? 'PR' : 'PRs'}',
    ];
    return 'Finished $cleanTitle on Zuno: ${parts.join(' • ')}';
  }
}
