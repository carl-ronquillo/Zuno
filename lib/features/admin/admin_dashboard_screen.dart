import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/features/admin/admin_repository.dart';
import 'package:zuno/features/auth/auth_state.dart';

final _adminStatsProvider = FutureProvider<AdminStatsSnapshot>((ref) {
  return ref.watch(adminRepositoryProvider).fetchStats();
});

final class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = ZunoColors.of(context);
    final statsAsync = ref.watch(_adminStatsProvider);

    return RefreshIndicator(
      color: colors.accent,
      onRefresh: () async => ref.invalidate(_adminStatsProvider),
      child: ListView(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'SYSTEM METRICS',
                style: ZunoTextStyles.headingLarge(colors.text),
              ),
              ZunoButton(
                label: 'SIGN OUT',
                variant: ZunoButtonVariant.secondary,
                fullWidth: false,
                onPressed: () async {
                  await ref.read(authControllerProvider.notifier).signOut();
                  if (context.mounted) context.go('/login');
                },
              ),
            ],
          ),
          const SizedBox(height: ZunoSpacing.s16),
          statsAsync.when(
            loading: () => const Center(child: DotScanner()),
            error: (_, _) => ZunoCard(
              child: Text(
                'Failed to load admin metrics.',
                style: ZunoTextStyles.bodyMedium(colors.accentText),
              ),
            ),
            data: (s) {
              final storageMb = (s.storageBytes / (1024 * 1024))
                  .toStringAsFixed(2);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  ZunoCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        _MetricTile(label: 'DAU', value: '${s.dau}'),
                        _MetricTile(label: 'WAU', value: '${s.wau}'),
                        _MetricTile(label: 'MAU', value: '${s.mau}'),
                      ],
                    ),
                  ),
                  const SizedBox(height: ZunoSpacing.s12),
                  ZunoCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'USERS BY STATUS',
                          style: ZunoTextStyles.labelMono(colors.textSecondary),
                        ),
                        const SizedBox(height: ZunoSpacing.s12),
                        for (final k in <String>[
                          'pending',
                          'approved',
                          'rejected',
                          'suspended',
                        ])
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: ZunoSpacing.s8,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  k.toUpperCase(),
                                  style: ZunoTextStyles.labelMono(colors.text),
                                ),
                                Text(
                                  '${s.usersByStatus[k] ?? 0}',
                                  style: ZunoTextStyles.displayMedium(
                                    k == 'pending'
                                        ? colors.accent
                                        : colors.text,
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
                          '30-DAY ACTIVITY & STORAGE',
                          style: ZunoTextStyles.labelMono(colors.textSecondary),
                        ),
                        const SizedBox(height: ZunoSpacing.s12),
                        Text(
                          'Workouts logged: ${s.recentWorkoutsCount}',
                          style: ZunoTextStyles.bodyLarge(colors.text),
                        ),
                        const SizedBox(height: ZunoSpacing.s4),
                        Text(
                          'Meals logged: ${s.recentMealsCount}',
                          style: ZunoTextStyles.bodyLarge(colors.text),
                        ),
                        const SizedBox(height: ZunoSpacing.s4),
                        Text(
                          'Active food photos: ${s.activeFoodPhotos} ($storageMb MB)',
                          style: ZunoTextStyles.bodyLarge(colors.text),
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
                          'AI PROVIDERS (30D)',
                          style: ZunoTextStyles.labelMono(colors.textSecondary),
                        ),
                        const SizedBox(height: ZunoSpacing.s12),
                        if (s.aiProviders.isEmpty)
                          Text(
                            'No AI calls recorded yet.',
                            style: ZunoTextStyles.bodyMedium(
                              colors.textSecondary,
                            ),
                          )
                        else
                          for (final p in s.aiProviders)
                            Padding(
                              padding: const EdgeInsets.only(
                                bottom: ZunoSpacing.s8,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(
                                    p.provider.toUpperCase(),
                                    style: ZunoTextStyles.labelMono(
                                      colors.text,
                                    ),
                                  ),
                                  Text(
                                    '${p.total} calls / ${p.failures} fail',
                                    style: ZunoTextStyles.labelMono(
                                      p.failures > 0
                                          ? colors.caution
                                          : colors.positive,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

final class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label, style: ZunoTextStyles.labelMono(colors.textSecondary)),
        const SizedBox(height: ZunoSpacing.s4),
        Text(value, style: ZunoTextStyles.displayLarge(colors.text)),
      ],
    );
  }
}
