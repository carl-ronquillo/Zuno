import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zuno/core/router/app_router.dart';
import 'package:zuno/core/theme/zuno_theme.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/features/auth/auth_state.dart';
import 'package:zuno/features/tutorial/uno_tutorial_overlay.dart';
import 'package:zuno/features/workout/rest_timer_controller.dart';

/// Settings screen: appearance, 3D body model gender, weight units,
/// default rest timer, privacy & data export, and account controls.
final class SettingsShellScreen extends ConsumerStatefulWidget {
  const SettingsShellScreen({super.key});

  @override
  ConsumerState<SettingsShellScreen> createState() =>
      _SettingsShellScreenState();
}

final class _SettingsShellScreenState
    extends ConsumerState<SettingsShellScreen> {
  String _unit = 'kg';
  String _sex = 'male';
  int _restSec = 180;
  double _plateKg = 5.0;
  bool _vibrate = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await ref.read(workoutRepositoryProvider).getSettings();
    if (mounted && s != null) {
      setState(() {
        _unit = s.unitSystem;
        _sex = s.sex == 'female' ? 'female' : 'male';
        _restSec = s.defaultRestSec;
        _plateKg = s.plateWeightKg;
        _vibrate = s.timerVibrate;
      });
    }
  }

  Future<void> _savePrefs() async {
    await ref
        .read(workoutRepositoryProvider)
        .saveSettings(
          UserSettingsTableCompanion(
            unitSystem: Value(_unit),
            sex: Value(_sex),
            defaultRestSec: Value(_restSec),
            plateWeightKg: Value(_plateKg),
            timerVibrate: Value(_vibrate),
          ),
        );
    await ref.read(restTimerProvider.notifier).setVibrateOnZero(_vibrate);
  }

  Future<void> _exportJson() async {
    setState(() => _busy = true);
    try {
      final env = ref.read(appEnvProvider);
      String jsonText;
      if (env.isConfigured &&
          Supabase.instance.client.auth.currentSession != null) {
        final resp = await Supabase.instance.client.functions.invoke(
          'export-data',
        );
        jsonText = const JsonEncoder.withIndent('  ').convert(resp.data);
      } else {
        final wRepo = ref.read(workoutRepositoryProvider);
        final sRepo = ref.read(sessionRepositoryProvider);
        final sessions = await sRepo.listCompletedSessions();
        final metrics = await wRepo.listBodyMetrics();
        jsonText = const JsonEncoder.withIndent('  ').convert(<String, Object>{
          'exported_at': DateTime.now().toIso8601String(),
          'source': 'local_offline_storage',
          'completed_sessions_count': sessions.length,
          'body_metrics_count': metrics.length,
        });
      }
      await SharePlus.instance.share(
        ShareParams(text: jsonText, subject: 'Zuno Data Export'),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not export your data right now.')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmDeleteAccount() async {
    final confirmCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Account'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Text(
              'Type DELETE below to permanently remove your account and all saved workouts.',
            ),
            const SizedBox(height: ZunoSpacing.s12),
            TextField(
              controller: confirmCtrl,
              decoration: const InputDecoration(labelText: 'Type DELETE'),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () =>
                Navigator.pop(ctx, confirmCtrl.text.trim() == 'DELETE'),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    confirmCtrl.dispose();
    if (ok != true) return;

    setState(() => _busy = true);
    try {
      final env = ref.read(appEnvProvider);
      if (env.isConfigured &&
          Supabase.instance.client.auth.currentSession != null) {
        await Supabase.instance.client.functions.invoke(
          'delete-account',
          body: const <String, String>{'confirm': 'DELETE'},
        );
      }
      await ref.read(authControllerProvider.notifier).signOut();
      if (mounted) context.go('/login');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _formatRest(int sec) {
    final m = sec ~/ 60;
    final s = sec % 60;
    if (m == 0) return '${s}s';
    if (s == 0) return '$m min';
    return '$m min ${s}s';
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final currentMode = ref.watch(themeModeProvider);
    final env = ref.watch(appEnvProvider);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: colors.text),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'SETTINGS',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ZunoSpacing.s16,
          ZunoSpacing.s16,
          ZunoSpacing.s16,
          96,
        ),
        children: <Widget>[
          const ZunoSectionHeader(
            title: 'Appearance',
            subtitle: 'Choose your preferred theme',
          ),
          const SizedBox(height: ZunoSpacing.s8),
          ZunoCard(
            child: Row(
              children: <Widget>[
                for (final entry in <(ThemeMode, String)>[
                  (ThemeMode.dark, 'Dark'),
                  (ThemeMode.light, 'Light'),
                  (ThemeMode.system, 'System'),
                ]) ...<Widget>[
                  Expanded(
                    child: ZunoButton(
                      label: entry.$2,
                      compact: true,
                      variant: currentMode == entry.$1
                          ? ZunoButtonVariant.primary
                          : ZunoButtonVariant.secondary,
                      onPressed: () => ref
                          .read(themeModeProvider.notifier)
                          .setMode(entry.$1),
                    ),
                  ),
                  if (entry.$1 != ThemeMode.system)
                    const SizedBox(width: ZunoSpacing.s8),
                ],
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s24),
          const ZunoSectionHeader(
            title: '3D Body Model',
            subtitle: 'Used across Exercise Guide and Muscle Freshness',
          ),
          const SizedBox(height: ZunoSpacing.s8),
          ZunoCard(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: ZunoButton(
                    label: 'Male',
                    icon: Icons.male_rounded,
                    compact: true,
                    variant: _sex != 'female'
                        ? ZunoButtonVariant.primary
                        : ZunoButtonVariant.secondary,
                    onPressed: () {
                      setState(() => _sex = 'male');
                      _savePrefs();
                    },
                  ),
                ),
                const SizedBox(width: ZunoSpacing.s8),
                Expanded(
                  child: ZunoButton(
                    label: 'Female',
                    icon: Icons.female_rounded,
                    compact: true,
                    variant: _sex == 'female'
                        ? ZunoButtonVariant.primary
                        : ZunoButtonVariant.secondary,
                    onPressed: () {
                      setState(() => _sex = 'female');
                      _savePrefs();
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s24),
          const ZunoSectionHeader(
            title: 'Starting Weight Unit & Rest',
            subtitle:
                'You can still mix kg, lbs, and plates freely on any exercise or set',
          ),
          const SizedBox(height: ZunoSpacing.s8),
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    for (final entry in <(String, String)>[
                      ('kg', 'kg'),
                      ('lbs', 'lbs'),
                      ('plates', 'Plates'),
                    ]) ...<Widget>[
                      Expanded(
                        child: ZunoButton(
                          label: entry.$2,
                          compact: true,
                          variant: _unit == entry.$1
                              ? ZunoButtonVariant.primary
                              : ZunoButtonVariant.secondary,
                          onPressed: () {
                            setState(() => _unit = entry.$1);
                            _savePrefs();
                          },
                        ),
                      ),
                      if (entry.$1 != 'plates')
                        const SizedBox(width: ZunoSpacing.s8),
                    ],
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'Default rest between sets',
                      style: ZunoTextStyles.bodyMedium(colors.text),
                    ),
                    Text(
                      _formatRest(_restSec),
                      style: ZunoTextStyles.headingMedium(colors.accentText),
                    ),
                  ],
                ),
                Slider(
                  value: _restSec.toDouble(),
                  min: 60,
                  max: 300,
                  divisions: 8,
                  activeColor: colors.accent,
                  onChanged: (v) {
                    setState(() => _restSec = v.round());
                    _savePrefs();
                  },
                ),
                Text(
                  '1 machine plate equals ${_plateKg.toStringAsFixed(1)} kg',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
                const SizedBox(height: ZunoSpacing.s12),
                ZunoButton(
                  label: _vibrate
                      ? 'Vibrate when rest ends: On'
                      : 'Vibrate when rest ends: Off',
                  icon: Icons.vibration_rounded,
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () {
                    setState(() => _vibrate = !_vibrate);
                    _savePrefs();
                  },
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'Allow Floating Rest Timer',
                  icon: Icons.picture_in_picture_alt_rounded,
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => ref
                      .read(restTimerProvider.notifier)
                      .requestOverlayPermission(),
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s24),
          const ZunoSectionHeader(
            title: 'Account & Privacy',
            subtitle: 'Your workouts stay saved on your phone even offline',
          ),
          const SizedBox(height: ZunoSpacing.s8),
          ZunoCard(
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: ZunoButton(
                        label: 'Terms',
                        compact: true,
                        variant: ZunoButtonVariant.secondary,
                        onPressed: () => context.push('/legal/terms'),
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    Expanded(
                      child: ZunoButton(
                        label: 'Privacy Policy',
                        compact: true,
                        variant: ZunoButtonVariant.secondary,
                        onPressed: () => context.push('/legal/privacy'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'Export My Data',
                  icon: Icons.download_rounded,
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: _busy ? null : _exportJson,
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: "Replay Uno's App Guide",
                  icon: Icons.school_rounded,
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool(kUnoTutorialSeenKey, false);
                    if (!context.mounted) return;
                    final router = ref.read(appRouterProvider);
                    ref
                        .read(unoTutorialControllerProvider.notifier)
                        .start(router);
                  },
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'Redo Profile Setup',
                  icon: Icons.tune_rounded,
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => context.push('/onboarding'),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'Sign Out',
                  icon: Icons.logout_rounded,
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () async {
                    await ref.read(authControllerProvider.notifier).signOut();
                    if (context.mounted) context.go('/login');
                  },
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'Delete Account',
                  compact: true,
                  variant: ZunoButtonVariant.text,
                  onPressed: _busy ? null : _confirmDeleteAccount,
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Center(
            child: Text(
              env.isConfigured ? 'Cloud sync connected' : 'Offline mode active',
              style: ZunoTextStyles.bodyMedium(
                colors.textSecondary,
              ).copyWith(fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }
}
