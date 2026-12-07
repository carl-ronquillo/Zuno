final class PlannedExerciseItem {
  const PlannedExerciseItem({
    required this.slug,
    required this.name,
    required this.isCompound,
    required this.sets,
    required this.repMin,
    required this.repMax,
    required this.restSec,
    this.supersetGroup,
  });

  final String slug;
  final String name;
  final bool isCompound;
  final int sets;
  final int repMin;
  final int repMax;
  final int restSec;
  final String? supersetGroup;

  PlannedExerciseItem copyWith({int? sets, String? supersetGroup}) {
    return PlannedExerciseItem(
      slug: slug,
      name: name,
      isCompound: isCompound,
      sets: sets ?? this.sets,
      repMin: repMin,
      repMax: repMax,
      restSec: restSec,
      supersetGroup: supersetGroup ?? this.supersetGroup,
    );
  }
}

final class TimeLimitedPlanResult {
  const TimeLimitedPlanResult({
    required this.exercises,
    required this.estimatedMinutes,
    required this.trimmedSetsCount,
    required this.supersetCount,
  });

  final List<PlannedExerciseItem> exercises;
  final int estimatedMinutes;
  final int trimmedSetsCount;
  final int supersetCount;
}

/// Availability-aware split ranking and time-limited session compression.
abstract final class PlannerRules {
  static const double minutesPerStandardSet = 2.5;
  static const double minutesPerSupersetPairSet = 3.2;

  /// Ranks split template IDs by fit for [daysPerWeek] (docs/spec/01-product.md).
  static List<String> rankSplitsForDays(int daysPerWeek) {
    return switch (daysPerWeek) {
      <= 3 => const <String>[
        'full_body',
        'ppl_3',
        'upper_lower',
        'anterior_posterior',
        'phul',
        'bro',
        'ppl_6',
      ],
      4 => const <String>[
        'upper_lower',
        'anterior_posterior',
        'phul',
        'full_body',
        'ppl_3',
        'bro',
        'ppl_6',
      ],
      5 => const <String>[
        'bro',
        'upper_lower',
        'ppl_6',
        'anterior_posterior',
        'phul',
        'ppl_3',
        'full_body',
      ],
      _ => const <String>[
        'ppl_6',
        'bro',
        'upper_lower',
        'anterior_posterior',
        'phul',
        'ppl_3',
        'full_body',
      ],
    };
  }

  /// Estimates session duration in minutes (~2.5 min per set including rest).
  static int estimateDurationMinutes(List<PlannedExerciseItem> items) {
    final supersetGroups = <String, List<PlannedExerciseItem>>{};
    var minutes = 0.0;

    for (final item in items) {
      if (item.supersetGroup != null) {
        supersetGroups
            .putIfAbsent(item.supersetGroup!, () => <PlannedExerciseItem>[])
            .add(item);
      } else {
        minutes += item.sets * minutesPerStandardSet;
      }
    }

    for (final group in supersetGroups.values) {
      if (group.length == 2) {
        final maxSets = group[0].sets > group[1].sets
            ? group[0].sets
            : group[1].sets;
        minutes += maxSets * minutesPerSupersetPairSet;
      } else {
        for (final g in group) {
          minutes += g.sets * minutesPerStandardSet;
        }
      }
    }
    return minutes.round();
  }

  /// Time-limited mode: keeps compounds first, trims accessory sets, and
  /// pairs isolation lifts into supersets to hit [availableMinutes].
  static TimeLimitedPlanResult compressToMinutes({
    required List<PlannedExerciseItem> input,
    required int availableMinutes,
  }) {
    // 1. Order compounds first, isolations second.
    final compounds = input.where((e) => e.isCompound).toList();
    final isolations = input.where((e) => !e.isCompound).toList();
    var working = <PlannedExerciseItem>[...compounds, ...isolations];
    var trimmed = 0;
    var supersets = 0;

    // 2. Pair isolations into supersets when over time budget.
    if (estimateDurationMinutes(working) > availableMinutes &&
        isolations.length >= 2) {
      var groupIdx = 1;
      for (var i = compounds.length; i + 1 < working.length; i += 2) {
        final label = 'SS$groupIdx';
        working[i] = working[i].copyWith(supersetGroup: label);
        working[i + 1] = working[i + 1].copyWith(supersetGroup: label);
        supersets++;
        groupIdx++;
      }
    }

    // 3. Trim isolation sets down to 2 sets, then 1 set if still over budget.
    for (final minSets in <int>[2, 1]) {
      for (var i = working.length - 1; i >= 0; i--) {
        if (estimateDurationMinutes(working) <= availableMinutes) break;
        if (!working[i].isCompound && working[i].sets > minSets) {
          final cut = working[i].sets - minSets;
          working[i] = working[i].copyWith(sets: minSets);
          trimmed += cut;
        }
      }
    }

    // 4. Trim compound sets to 2 if still over budget.
    for (var i = working.length - 1; i >= 0; i--) {
      if (estimateDurationMinutes(working) <= availableMinutes) break;
      if (working[i].isCompound && working[i].sets > 2) {
        final cut = working[i].sets - 2;
        working[i] = working[i].copyWith(sets: 2);
        trimmed += cut;
      }
    }

    return TimeLimitedPlanResult(
      exercises: working,
      estimatedMinutes: estimateDurationMinutes(working),
      trimmedSetsCount: trimmed,
      supersetCount: supersets,
    );
  }
}
