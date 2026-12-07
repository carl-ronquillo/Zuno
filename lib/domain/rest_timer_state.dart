/// Timestamp-based rest timer model.
/// Stores [endEpochMs] rather than counting ticks so it survives backgrounding
/// and process restarts accurately (docs/spec/01-product.md).
final class RestTimerState {
  const RestTimerState({
    required this.isActive,
    required this.totalDurationSec,
    required this.endEpochMs,
    this.exerciseSlug,
    this.exerciseName,
  });

  const RestTimerState.idle()
    : this(isActive: false, totalDurationSec: 180, endEpochMs: 0);

  final bool isActive;
  final int totalDurationSec;
  final int endEpochMs;
  final String? exerciseSlug;
  final String? exerciseName;

  factory RestTimerState.start({
    required int durationSec,
    required DateTime now,
    String? exerciseSlug,
    String? exerciseName,
  }) {
    final safeDuration = durationSec.clamp(10, 900);
    return RestTimerState(
      isActive: true,
      totalDurationSec: safeDuration,
      endEpochMs: now.millisecondsSinceEpoch + safeDuration * 1000,
      exerciseSlug: exerciseSlug,
      exerciseName: exerciseName,
    );
  }

  int remainingSeconds(DateTime now) {
    if (!isActive) return 0;
    final diffMs = endEpochMs - now.millisecondsSinceEpoch;
    if (diffMs <= 0) return 0;
    return (diffMs / 1000).ceil();
  }

  bool isFinished(DateTime now) {
    return isActive && now.millisecondsSinceEpoch >= endEpochMs;
  }

  double progress(DateTime now) {
    if (!isActive || totalDurationSec <= 0) return 0;
    final rem = remainingSeconds(now);
    return (rem / totalDurationSec).clamp(0.0, 1.0);
  }

  /// Adjusts timer by [deltaSeconds] (typically +30 or -30).
  RestTimerState adjust(int deltaSeconds, DateTime now) {
    if (!isActive) return this;
    final currentRem = remainingSeconds(now);
    final nextRem = (currentRem + deltaSeconds).clamp(0, 900);
    final nextTotal = nextRem > totalDurationSec ? nextRem : totalDurationSec;
    return RestTimerState(
      isActive: true,
      totalDurationSec: nextTotal,
      endEpochMs: now.millisecondsSinceEpoch + nextRem * 1000,
      exerciseSlug: exerciseSlug,
      exerciseName: exerciseName,
    );
  }

  static String formatMmSs(int seconds) {
    final safe = seconds < 0 ? 0 : seconds;
    final m = (safe ~/ 60).toString().padLeft(2, '0');
    final s = (safe % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
