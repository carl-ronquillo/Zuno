import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/core/env/app_env.dart';

const String _firstLaunchKey = 'zuno.has_launched_before';

/// Result of parallel startup work executed during the launch sequence.
final class BootstrapResult {
  const BootstrapResult({
    required this.isFirstLaunch,
    required this.initialRoute,
    required this.envConfigured,
  });

  final bool isFirstLaunch;
  final String initialRoute;
  final bool envConfigured;
}

/// Provides the runtime [AppEnv] loaded via `--dart-define-from-file`.
final appEnvProvider = Provider<AppEnv>((ref) => AppEnv.fromDefines());

/// Runs startup initialization in parallel with the launch sequence animation.
///
/// Phase 2 extends this to check the Supabase session and role.
/// Phase 3 extends this to unlock the SQLCipher Drift database.
final bootstrapProvider = FutureProvider<BootstrapResult>((ref) async {
  final env = ref.watch(appEnvProvider);
  env.assertTransportSecurity();

  final prefs = await SharedPreferences.getInstance();
  final hasLaunchedBefore = prefs.getBool(_firstLaunchKey) ?? false;
  if (!hasLaunchedBefore) {
    await prefs.setBool(_firstLaunchKey, true);
  }

  return BootstrapResult(
    isFirstLaunch: !hasLaunchedBefore,
    initialRoute: '/today',
    envConfigured: env.isConfigured,
  );
});
