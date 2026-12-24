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

final class SplitOptionInfo {
  const SplitOptionInfo({
    required this.id,
    required this.title,
    required this.badge,
    required this.reason,
    required this.dayPreview,
    required this.idealDays,
  });

  final String id;
  final String title;
  final String badge;
  final String reason;
  final List<String> dayPreview;
  final int idealDays;
}

/// Availability-aware split ranking and time-limited session compression.
abstract final class PlannerRules {
  static const double minutesPerStandardSet = 2.5;
  static const double minutesPerSupersetPairSet = 3.2;

  static const Map<String, SplitOptionInfo> _splitCatalog =
      <String, SplitOptionInfo>{
        'full_body_2': SplitOptionInfo(
          id: 'full_body_2',
          title: 'Full Body (2-Day)',
          badge: 'Best for 2 days',
          reason:
              'Great for busy schedules. Trains every major muscle twice a week so nothing falls behind.',
          dayPreview: <String>['Full Body A', 'Full Body B'],
          idealDays: 2,
        ),
        'full_body': SplitOptionInfo(
          id: 'full_body',
          title: 'Full Body (3-Day)',
          badge: 'Top pick',
          reason:
              'Great for balanced overall growth. Hits every muscle 3 times a week with full rest days between workouts.',
          dayPreview: <String>['Full Body A', 'Full Body B', 'Full Body C'],
          idealDays: 3,
        ),
        'ppl_3': SplitOptionInfo(
          id: 'ppl_3',
          title: 'Push / Pull / Legs (3-Day)',
          badge: 'Focused days',
          reason:
              'Clean and simple. Groups pushing muscles, pulling muscles, and legs into 3 focused gym sessions.',
          dayPreview: <String>['Push', 'Pull', 'Legs'],
          idealDays: 3,
        ),
        'upper_lower': SplitOptionInfo(
          id: 'upper_lower',
          title: 'Upper / Lower (4-Day)',
          badge: 'Best for overall growth',
          reason:
              'Great for balanced overall growth. Hits upper body twice and lower body twice a week with strong recovery.',
          dayPreview: <String>['Upper A', 'Lower A', 'Upper B', 'Lower B'],
          idealDays: 4,
        ),
        'anterior_posterior': SplitOptionInfo(
          id: 'anterior_posterior',
          title: 'Anterior / Posterior (4-Day)',
          badge: 'No full leg day',
          reason:
              'Great if you get tired of a whole workout just for legs. Pairs front-body and back-body muscles so you train upper body every session.',
          dayPreview: <String>[
            'Anterior A',
            'Posterior A',
            'Anterior B',
            'Posterior B',
          ],
          idealDays: 4,
        ),
        'phul': SplitOptionInfo(
          id: 'phul',
          title: 'PHUL Strength + Size (4-Day)',
          badge: 'Strength + Pump',
          reason:
              'Mixes 2 heavy strength days with 2 higher-rep muscle-building days for both size and heavier lifts.',
          dayPreview: <String>[
            'Upper Power',
            'Lower Power',
            'Upper Size',
            'Lower Size',
          ],
          idealDays: 4,
        ),
        'ppl_ul_5': SplitOptionInfo(
          id: 'ppl_ul_5',
          title: 'PPL + Upper / Lower (5-Day)',
          badge: 'Top 5-day pick',
          reason:
              'Best balance for 5 days. Trains every major muscle twice a week without needing 6 gym days.',
          dayPreview: <String>['Push', 'Pull', 'Legs', 'Upper', 'Lower'],
          idealDays: 5,
        ),
        'bro': SplitOptionInfo(
          id: 'bro',
          title: '5-Day Body Part Split',
          badge: 'Max muscle focus',
          reason:
              'One dedicated day each for Chest, Back, Shoulders, Legs, and Arms. Easy to stay fresh and chase a big pump.',
          dayPreview: <String>['Chest', 'Back', 'Shoulders', 'Legs', 'Arms'],
          idealDays: 5,
        ),
        'ppl_6': SplitOptionInfo(
          id: 'ppl_6',
          title: 'Push / Pull / Legs (6-Day)',
          badge: 'Classic 6-day',
          reason:
              'The go-to 6-day split. Trains every muscle twice a week with separate Push, Pull, and Leg workouts.',
          dayPreview: <String>[
            'Push A',
            'Pull A',
            'Legs A',
            'Push B',
            'Pull B',
            'Legs B',
          ],
          idealDays: 6,
        ),
        'arnold_6': SplitOptionInfo(
          id: 'arnold_6',
          title: 'Arnold Split (6-Day)',
          badge: 'Bigger arms & delts',
          reason:
              'Pairs Chest & Back together and gives Shoulders & Arms their own dedicated day twice a week.',
          dayPreview: <String>[
            'Chest+Back A',
            'Delts+Arms A',
            'Legs A',
            'Chest+Back B',
            'Delts+Arms B',
            'Legs B',
          ],
          idealDays: 6,
        ),
      };

  static List<SplitOptionInfo> get allSplitOptions =>
      _splitCatalog.values.toList(growable: false);

  static SplitOptionInfo splitInfoById(String id) =>
      _splitCatalog[id] ?? _splitCatalog['upper_lower']!;

  /// Curated top split choices with plain-English gym reasons for [daysPerWeek].
  static List<SplitOptionInfo> recommendedSplitsForDays(int daysPerWeek) {
    final ids = switch (daysPerWeek) {
      <= 2 => const <String>['full_body_2', 'upper_lower'],
      3 => const <String>['full_body', 'ppl_3', 'upper_lower'],
      4 => const <String>['upper_lower', 'anterior_posterior', 'phul'],
      5 => const <String>['ppl_ul_5', 'bro', 'upper_lower'],
      _ => const <String>['ppl_6', 'arnold_6', 'ppl_ul_5'],
    };
    return ids.map((id) => _splitCatalog[id]!).toList(growable: false);
  }

  /// Suggested default weekdays (1=Mon .. 7=Sun) for a chosen number of days.
  static Set<int> defaultWeekdaysForCount(int daysPerWeek) {
    return switch (daysPerWeek) {
      <= 2 => <int>{1, 4},
      3 => <int>{1, 3, 5},
      4 => <int>{1, 2, 4, 5},
      5 => <int>{1, 2, 3, 5, 6},
      6 => <int>{1, 2, 3, 4, 5, 6},
      _ => <int>{1, 2, 3, 4, 5, 6, 7},
    };
  }

  /// Ranks split template IDs by fit for [daysPerWeek] (docs/spec/01-product.md).
  static List<String> rankSplitsForDays(int daysPerWeek) {
    return switch (daysPerWeek) {
      <= 2 => const <String>[
        'full_body_2',
        'full_body',
        'upper_lower',
        'anterior_posterior',
        'ppl_3',
        'phul',
        'ppl_ul_5',
        'bro',
        'ppl_6',
        'arnold_6',
      ],
      3 => const <String>[
        'full_body',
        'ppl_3',
        'upper_lower',
        'anterior_posterior',
        'phul',
        'ppl_ul_5',
        'bro',
        'ppl_6',
        'arnold_6',
      ],
      4 => const <String>[
        'upper_lower',
        'anterior_posterior',
        'phul',
        'ppl_ul_5',
        'full_body',
        'ppl_3',
        'bro',
        'ppl_6',
        'arnold_6',
      ],
      5 => const <String>[
        'ppl_ul_5',
        'bro',
        'upper_lower',
        'anterior_posterior',
        'ppl_6',
        'arnold_6',
        'phul',
        'ppl_3',
        'full_body',
      ],
      _ => const <String>[
        'ppl_6',
        'arnold_6',
        'ppl_ul_5',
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
