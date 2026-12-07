import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_theme.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';

/// Phase 0 scaffold placeholder screen displaying real Zuno design tokens,
/// dot-matrix loaders, and phase tracking without stock Material chrome.
final class FeaturePlaceholderScreen extends StatelessWidget {
  const FeaturePlaceholderScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.phaseLabel,
  });

  final String title;
  final String subtitle;
  final String phaseLabel;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        const DotGridBackdrop(opacity: 0.04),
        Padding(
          padding: const EdgeInsets.all(ZunoSpacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                phaseLabel,
                style: ZunoTextStyles.labelMono(colors.accentText),
              ),
              const SizedBox(height: ZunoSpacing.s8),
              Text(title, style: ZunoTextStyles.headingLarge(colors.text)),
              const SizedBox(height: ZunoSpacing.s8),
              Text(
                subtitle,
                style: ZunoTextStyles.bodyMedium(colors.textSecondary),
              ),
              const SizedBox(height: ZunoSpacing.s24),
              ZunoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'SCAFFOLD CHECK',
                      style: ZunoTextStyles.labelMono(colors.textSecondary),
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                    const DotProgressRow(progress: 0.1, dotCount: 11),
                    const SizedBox(height: ZunoSpacing.s12),
                    const DotScanner(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Phase 0 settings screen with persistent Dark / Light / System mode toggle.
final class SettingsShellScreen extends ConsumerWidget {
  const SettingsShellScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = ZunoColors.of(context);
    final currentMode = ref.watch(themeModeProvider);
    final env = ref.watch(appEnvProvider);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => context.pop(),
          child: Center(
            child: Text('BACK', style: ZunoTextStyles.labelMono(colors.text)),
          ),
        ),
        title: Text(
          'SETTINGS',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        children: <Widget>[
          Text(
            'APPEARANCE',
            style: ZunoTextStyles.labelMono(colors.textSecondary),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                for (final entry in <(ThemeMode, String)>[
                  (ThemeMode.dark, 'Dark (Default)'),
                  (ThemeMode.light, 'Light'),
                  (ThemeMode.system, 'System'),
                ]) ...<Widget>[
                  ZunoButton(
                    label: entry.$2,
                    variant: currentMode == entry.$1
                        ? ZunoButtonVariant.primary
                        : ZunoButtonVariant.secondary,
                    onPressed: () {
                      ref.read(themeModeProvider.notifier).setMode(entry.$1);
                    },
                  ),
                  if (entry.$1 != ThemeMode.system)
                    const SizedBox(height: ZunoSpacing.s8),
                ],
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s24),
          Text(
            'ENVIRONMENT',
            style: ZunoTextStyles.labelMono(colors.textSecondary),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  env.isConfigured
                      ? 'Supabase config loaded via dart-define.'
                      : 'Supabase env not set. Running local scaffold mode.',
                  style: ZunoTextStyles.bodyMedium(colors.text),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Text(
                  'Pass --dart-define-from-file=env/prod.json once ready.',
                  style: ZunoTextStyles.labelMono(colors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
