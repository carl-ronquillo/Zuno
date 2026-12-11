import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/anatomy_body_view.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

/// Plain-English Exercise Guide with 3D Male/Female body muscle map,
/// step-by-step form cues, mistakes to avoid, and easy swaps.
final class ExerciseDetailScreen extends ConsumerWidget {
  const ExerciseDetailScreen({super.key, required this.slug});

  final String slug;

  String _titleCase(String raw) {
    return raw
        .split(RegExp(r'[\s_-]+'))
        .where((s) => s.isNotEmpty)
        .map((s) => '${s[0].toUpperCase()}${s.substring(1)}')
        .join(' ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Exercise Guide',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: FutureBuilder<ExercisesTableData?>(
        future: ref.read(workoutRepositoryProvider).getExerciseBySlug(slug),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: DotScanner());
          }
          final ex = snap.data!;
          final secondary = (jsonDecode(
            ex.secondaryMusclesJson,
          ) as List<Object?>).map((e) => e.toString()).toList();
          final cues = (jsonDecode(ex.cuesJson) as List<Object?>)
              .map((e) => e.toString())
              .toList();
          final mistakes = (jsonDecode(ex.commonMistakesJson) as List<Object?>)
              .map((e) => e.toString())
              .toList();
          final swaps = (jsonDecode(ex.swapSlugsJson) as List<Object?>)
              .map((e) => e.toString())
              .toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              ZunoSpacing.s16,
              ZunoSpacing.s16,
              ZunoSpacing.s16,
              96,
            ),
            children: <Widget>[
              Text(ex.name, style: ZunoTextStyles.headingLarge(colors.text)),
              const SizedBox(height: ZunoSpacing.s4),
              Wrap(
                spacing: ZunoSpacing.s8,
                runSpacing: ZunoSpacing.s4,
                children: <Widget>[
                  _InfoTag(label: _titleCase(ex.equipment), colors: colors),
                  _InfoTag(
                    label: '${ex.defaultRepMin}-${ex.defaultRepMax} reps',
                    colors: colors,
                  ),
                  _InfoTag(
                    label: 'Add +${ex.loadIncrementKg} kg when ready',
                    colors: colors,
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s16),
              ZunoCard(
                child: Column(
                  children: <Widget>[
                    AnatomyBodyView(
                      highlightedMuscles: <String>{ex.primaryMuscle},
                      secondaryMuscles: secondary.toSet(),
                      height: 270,
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        _LegendDot(
                          color: colors.accent,
                          label: 'Main: ${_titleCase(ex.primaryMuscle)}',
                        ),
                        if (secondary.isNotEmpty) ...<Widget>[
                          const SizedBox(width: ZunoSpacing.s16),
                          Flexible(
                            child: _LegendDot(
                              color: ZunoPalette.caution,
                              label:
                                  'Helper: ${secondary.map(_titleCase).join(', ')}',
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ZunoSpacing.s12),
              ZunoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Icon(
                          Icons.check_circle_rounded,
                          size: 18,
                          color: colors.positive,
                        ),
                        const SizedBox(width: ZunoSpacing.s8),
                        Text(
                          'How to do it',
                          style: ZunoTextStyles.headingMedium(colors.text),
                        ),
                      ],
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    for (final c in cues)
                      Padding(
                        padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '• ',
                              style: ZunoTextStyles.bodyMedium(colors.positive),
                            ),
                            Expanded(
                              child: Text(
                                c,
                                style: ZunoTextStyles.bodyMedium(colors.text),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: ZunoSpacing.s8),
                    Row(
                      children: <Widget>[
                        Icon(
                          Icons.warning_amber_rounded,
                          size: 18,
                          color: colors.caution,
                        ),
                        const SizedBox(width: ZunoSpacing.s8),
                        Text(
                          'Avoid these mistakes',
                          style: ZunoTextStyles.headingMedium(colors.text),
                        ),
                      ],
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    for (final m in mistakes)
                      Padding(
                        padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '• ',
                              style: ZunoTextStyles.bodyMedium(colors.caution),
                            ),
                            Expanded(
                              child: Text(
                                m,
                                style: ZunoTextStyles.bodyMedium(
                                  colors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: ZunoSpacing.s12),
              ZunoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Why this works',
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                    const SizedBox(height: ZunoSpacing.s4),
                    Text(
                      ex.evidenceNote,
                      style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                    Text(
                      'Gym tip',
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                    const SizedBox(height: ZunoSpacing.s4),
                    Text(
                      ex.traditionalNote,
                      style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                    ),
                  ],
                ),
              ),
              if (swaps.isNotEmpty) ...<Widget>[
                const SizedBox(height: ZunoSpacing.s16),
                Text(
                  'Good swaps if the machine is busy',
                  style: ZunoTextStyles.headingMedium(colors.text),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Wrap(
                  spacing: ZunoSpacing.s8,
                  runSpacing: ZunoSpacing.s8,
                  children: <Widget>[
                    for (final s in swaps)
                      ZunoPillChip(
                        label: _titleCase(s),
                        icon: Icons.swap_horiz_rounded,
                        selected: false,
                        onTap: () => context.push('/exercises/$s'),
                      ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

final class _InfoTag extends StatelessWidget {
  const _InfoTag({required this.label, required this.colors});

  final String label;
  final ZunoColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.line),
      ),
      child: Text(
        label,
        style: ZunoTextStyles.bodyMedium(
          colors.textSecondary,
        ).copyWith(fontSize: 12.5),
      ),
    );
  }
}

final class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: ZunoTextStyles.bodyMedium(colors.text),
          ),
        ),
      ],
    );
  }
}
