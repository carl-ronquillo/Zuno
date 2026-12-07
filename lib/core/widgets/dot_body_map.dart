import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';

/// Dot-matrix muscle body map rendered via the shared [DotMatrixPainter].
///
/// Supports highlighting a primary + secondary target muscles (Exercise Detail /
/// Muscle Browser) or displaying per-muscle recovery heat (0..100%).
final class DotBodyMap extends StatelessWidget {
  const DotBodyMap({
    super.key,
    this.primaryMuscle,
    this.secondaryMuscles = const <String>[],
    this.recoveryHeatPct,
    this.pitch = 7,
    this.heroTag,
  });

  final String? primaryMuscle;
  final List<String> secondaryMuscles;
  final Map<String, int>? recoveryHeatPct;
  final double pitch;
  final String? heroTag;

  static const int _cols = 11;
  static const int _rows = 15;

  /// Canonical dot clusters for each muscle group on an 11x15 anatomical grid.
  static const Map<String, List<(int, int)>>
  muscleClusters = <String, List<(int, int)>>{
    'shoulders': <(int, int)>[(2, 2), (3, 2), (7, 2), (8, 2), (2, 3), (8, 3)],
    'chest': <(int, int)>[(4, 3), (5, 3), (6, 3), (4, 4), (5, 4), (6, 4)],
    'back': <(int, int)>[(3, 3), (7, 3), (3, 4), (7, 4), (4, 5), (6, 5)],
    'biceps': <(int, int)>[(2, 4), (8, 4), (2, 5), (8, 5)],
    'triceps': <(int, int)>[(1, 4), (9, 4), (1, 5), (9, 5)],
    'forearms': <(int, int)>[(1, 6), (9, 6), (1, 7), (9, 7)],
    'abs': <(int, int)>[(5, 5), (4, 6), (5, 6), (6, 6), (4, 7), (5, 7), (6, 7)],
    'glutes': <(int, int)>[(4, 8), (5, 8), (6, 8)],
    'quads': <(int, int)>[
      (3, 9),
      (4, 9),
      (6, 9),
      (7, 9),
      (3, 10),
      (4, 10),
      (6, 10),
      (7, 10),
    ],
    'hamstrings': <(int, int)>[(3, 11), (4, 11), (6, 11), (7, 11)],
    'calves': <(int, int)>[
      (3, 12),
      (7, 12),
      (3, 13),
      (7, 13),
      (3, 14),
      (7, 14),
    ],
  };

  static const List<(int, int)> _headSilhouette = <(int, int)>[
    (5, 0),
    (4, 1),
    (5, 1),
    (6, 1),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final dots = <DotCell>[];

    // Subtle anatomical silhouette head.
    for (final (c, r) in _headSilhouette) {
      dots.add(
        DotCell(
          col: c,
          row: r,
          color: colors.dotIdle,
          diameter: 2.2,
          opacity: 0.6,
        ),
      );
    }

    final primary = primaryMuscle?.toLowerCase();
    final secondaries = secondaryMuscles.map((e) => e.toLowerCase()).toSet();

    for (final entry in muscleClusters.entries) {
      final muscle = entry.key;
      final coords = entry.value;

      Color color = colors.dotIdle;
      double diameter = ZunoDotMetrics.dotSmall;
      double opacity = 0.45;

      if (recoveryHeatPct != null && recoveryHeatPct!.containsKey(muscle)) {
        final pct = recoveryHeatPct![muscle]!;
        if (pct < 60) {
          color = colors.accent;
          diameter = ZunoDotMetrics.dotLarge;
          opacity = 1.0;
        } else if (pct < 90) {
          color = colors.caution;
          diameter = ZunoDotMetrics.dotMedium;
          opacity = 0.9;
        } else {
          color = colors.positive;
          diameter = ZunoDotMetrics.dotMedium;
          opacity = 0.75;
        }
      } else if (primary == muscle) {
        color = colors.accent;
        diameter = ZunoDotMetrics.dotLarge;
        opacity = 1.0;
      } else if (secondaries.contains(muscle) ||
          (muscle == 'shoulders' &&
              (secondaries.contains('front_delts') ||
                  secondaries.contains('rear_delts')))) {
        color = colors.text;
        diameter = ZunoDotMetrics.dotMedium;
        opacity = 0.85;
      }

      for (final (c, r) in coords) {
        dots.add(
          DotCell(
            col: c,
            row: r,
            color: color,
            diameter: diameter,
            opacity: opacity,
          ),
        );
      }
    }

    final view = DotMatrixView(
      columns: _cols,
      rows: _rows,
      pitch: pitch,
      dots: dots,
      semanticLabel: primary != null
          ? 'Targeted muscle: $primary'
          : 'Body recovery map',
    );

    if (heroTag == null) return view;
    return Hero(tag: heroTag!, child: view);
  }
}
