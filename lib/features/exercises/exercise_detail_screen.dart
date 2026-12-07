import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_body_map.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

/// Exercise detail: Hero body map, Phase 2 animation slot, cues, mistakes,
/// evidence and traditional notes, and swap alternatives.
final class ExerciseDetailScreen extends ConsumerWidget {
  const ExerciseDetailScreen({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'MOVEMENT SPEC',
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
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            children: <Widget>[
              Text(ex.name, style: ZunoTextStyles.headingLarge(colors.text)),
              const SizedBox(height: ZunoSpacing.s4),
              Text(
                '${ex.primaryMuscle.toUpperCase()} / ${ex.equipment.toUpperCase()} / ${ex.defaultRepMin}-${ex.defaultRepMax} REPS / +${ex.loadIncrementKg} KG',
                style: ZunoTextStyles.labelMono(colors.textSecondary),
              ),
              const SizedBox(height: ZunoSpacing.s16),
              ZunoCard(
                child: Row(
                  children: <Widget>[
                    DotBodyMap(
                      primaryMuscle: ex.primaryMuscle,
                      secondaryMuscles: secondary,
                      pitch: 7,
                      heroTag: 'bodymap.${ex.slug}',
                    ),
                    const SizedBox(width: ZunoSpacing.s16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'TARGET MUSCLE',
                            style: ZunoTextStyles.labelMono(colors.accentText),
                          ),
                          Text(
                            ex.primaryMuscle.toUpperCase(),
                            style: ZunoTextStyles.headingMedium(colors.text),
                          ),
                          const SizedBox(height: ZunoSpacing.s8),
                          if (secondary.isNotEmpty) ...<Widget>[
                            Text(
                              'SECONDARY',
                              style: ZunoTextStyles.labelMono(
                                colors.textSecondary,
                              ),
                            ),
                            Text(
                              secondary.join(', ').toUpperCase(),
                              style: ZunoTextStyles.bodyMedium(colors.text),
                            ),
                          ],
                          const SizedBox(height: ZunoSpacing.s12),
                          // Phase 2 Rive/Lottie animation slot reserved per 01-product.md.
                          Container(
                            padding: const EdgeInsets.all(ZunoSpacing.s8),
                            decoration: BoxDecoration(
                              color: colors.surface2,
                              borderRadius: ZunoRadius.smBorder,
                              border: Border.all(color: colors.line),
                            ),
                            child: Text(
                              'FORM ANIMATION SLOT (PHASE 2)',
                              style: ZunoTextStyles.labelMono(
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
                      'EXECUTION CUES',
                      style: ZunoTextStyles.labelMono(colors.textSecondary),
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    for (final c in cues)
                      Padding(
                        padding: const EdgeInsets.only(bottom: ZunoSpacing.s4),
                        child: Text(
                          '+ $c',
                          style: ZunoTextStyles.bodyMedium(colors.text),
                        ),
                      ),
                    const SizedBox(height: ZunoSpacing.s12),
                    Text(
                      'COMMON MISTAKES',
                      style: ZunoTextStyles.labelMono(colors.caution),
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    for (final m in mistakes)
                      Padding(
                        padding: const EdgeInsets.only(bottom: ZunoSpacing.s4),
                        child: Text(
                          '- $m',
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ),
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
                      'EVIDENCE NOTE',
                      style: ZunoTextStyles.labelMono(colors.positive),
                    ),
                    const SizedBox(height: ZunoSpacing.s4),
                    Text(
                      ex.evidenceNote,
                      style: ZunoTextStyles.bodyMedium(colors.text),
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                    Text(
                      'GYM TRADITION',
                      style: ZunoTextStyles.labelMono(colors.textSecondary),
                    ),
                    const SizedBox(height: ZunoSpacing.s4),
                    Text(
                      ex.traditionalNote,
                      style: ZunoTextStyles.bodyMedium(colors.text),
                    ),
                  ],
                ),
              ),
              if (swaps.isNotEmpty) ...<Widget>[
                const SizedBox(height: ZunoSpacing.s12),
                Text(
                  'SWAP ALTERNATIVES',
                  style: ZunoTextStyles.labelMono(colors.textSecondary),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Wrap(
                  spacing: ZunoSpacing.s8,
                  runSpacing: ZunoSpacing.s8,
                  children: <Widget>[
                    for (final s in swaps)
                      ZunoButton(
                        label: s.replaceAll('-', ' ').toUpperCase(),
                        fullWidth: false,
                        variant: ZunoButtonVariant.secondary,
                        onPressed: () => context.push('/exercises/$s'),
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
