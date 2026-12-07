import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zuno/core/theme/zuno_theme.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/features/auth/auth_state.dart';
import 'package:zuno/features/workout/rest_timer_controller.dart';

/// Settings screen: appearance (Dark/Light/System), weight units & plate kg,
/// default rest timer & vibration, overlay permission, legal docs, JSON export,
/// account deletion, and sign out.
final class SettingsShellScreen extends ConsumerStatefulWidget {
  const SettingsShellScreen({super.key});

  @override
  ConsumerState<SettingsShellScreen> createState() =>
      _SettingsShellScreenState();
}

final class _SettingsShellScreenState
    extends ConsumerState<SettingsShellScreen> {
  String _unit = 'kg';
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
          'source': 'local_offline_drift',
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
          const SnackBar(content: Text('Could not export data right now.')),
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
        title: const Text('DELETE ACCOUNT'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Text(
              'Type DELETE to permanently remove your server data and account.',
            ),
            const SizedBox(height: ZunoSpacing.s12),
            TextField(
              controller: confirmCtrl,
              decoration: const InputDecoration(labelText: 'TYPE DELETE'),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () =>
                Navigator.pop(ctx, confirmCtrl.text.trim() == 'DELETE'),
            child: const Text('DELETE'),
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

  @override
  Widget build(BuildContext context) {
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
          const SizedBox(height: ZunoSpacing.s16),
          Text(
            'LIFTING UNITS & REST TIMER',
            style: ZunoTextStyles.labelMono(colors.textSecondary),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    for (final u in const <String>[
                      'kg',
                      'lbs',
                      'plates',
                    ]) ...<Widget>[
                      Expanded(
                        child: ZunoButton(
                          label: u.toUpperCase(),
                          variant: _unit == u
                              ? ZunoButtonVariant.primary
                              : ZunoButtonVariant.secondary,
                          onPressed: () {
                            setState(() => _unit = u);
                            _savePrefs();
                          },
                        ),
                      ),
                      if (u != 'plates') const SizedBox(width: ZunoSpacing.s8),
                    ],
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s12),
                Text(
                  '1 PLATE = ${_plateKg.toStringAsFixed(1)} KG  /  REST = ${_restSec}s',
                  style: ZunoTextStyles.labelMono(colors.textSecondary),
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
                ZunoButton(
                  label: _vibrate
                      ? 'TIMER ZERO VIBRATION: ON'
                      : 'TIMER ZERO VIBRATION: OFF',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () {
                    setState(() => _vibrate = !_vibrate);
                    _savePrefs();
                  },
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'FLOATING OVERLAY PERMISSION',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => ref
                      .read(restTimerProvider.notifier)
                      .requestOverlayPermission(),
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s16),
          Text(
            'LEGAL & DATA',
            style: ZunoTextStyles.labelMono(colors.textSecondary),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          ZunoCard(
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: ZunoButton(
                        label: 'TERMS',
                        variant: ZunoButtonVariant.secondary,
                        onPressed: () => context.push('/legal/terms'),
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    Expanded(
                      child: ZunoButton(
                        label: 'PRIVACY',
                        variant: ZunoButtonVariant.secondary,
                        onPressed: () => context.push('/legal/privacy'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'EXPORT DATA (JSON)',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: _busy ? null : _exportJson,
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'REDO ONBOARDING SURVEY',
                  variant: ZunoButtonVariant.text,
                  onPressed: () => context.push('/onboarding'),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'SIGN OUT',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () async {
                    await ref.read(authControllerProvider.notifier).signOut();
                    if (context.mounted) context.go('/login');
                  },
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'DELETE ACCOUNT',
                  variant: ZunoButtonVariant.text,
                  onPressed: _busy ? null : _confirmDeleteAccount,
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Text(
            env.isConfigured
                ? 'ENV: SUPABASE CONFIGURED'
                : 'ENV: LOCAL OFFLINE MODE',
            style: ZunoTextStyles.labelMono(colors.textSecondary),
          ),
        ],
      ),
    );
  }
}
