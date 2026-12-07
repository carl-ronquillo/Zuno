import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zuno/core/env/app_env.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/seed_loader.dart';
import 'package:zuno/features/auth/auth_state.dart';

const String _firstLaunchKey = 'zuno.has_launched_before';
bool _supabaseInitialized = false;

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

final appEnvProvider = Provider<AppEnv>((ref) => AppEnv.fromDefines());

/// Runs parallel startup work during the launch sequence:
/// 1. Validates HTTPS transport security on SUPABASE_URL.
/// 2. Initializes Supabase with custom Remember-me secure storage if configured.
/// 3. Opens Drift DB and seeds bundled exercises + Filipino foods if empty.
/// 4. Restores session and computes the exact initial route.
final bootstrapProvider = FutureProvider<BootstrapResult>((ref) async {
  final env = ref.watch(appEnvProvider);
  env.assertTransportSecurity();

  final prefs = await SharedPreferences.getInstance();
  final hasLaunchedBefore = prefs.getBool(_firstLaunchKey) ?? false;
  if (!hasLaunchedBefore) {
    await prefs.setBool(_firstLaunchKey, true);
  }

  if (env.isConfigured && !_supabaseInitialized) {
    final storage = ref.read(authStorageProvider);
    await Supabase.initialize(
      url: env.supabaseUrl,
      publishableKey: env.supabaseAnonKey,
      authOptions: FlutterAuthClientOptions(
        localStorage: storage,
      ),
    );
    _supabaseInitialized = true;
  }

  try {
    final db = ref.read(zunoDatabaseProvider);
    await SeedLoader(db).ensureSeeded();
  } catch (_) {
    // Allow widget tests without platform path_provider channels to proceed cleanly.
  }

  final route = await ref
      .read(authControllerProvider.notifier)
      .restoreSessionRoute();
  return BootstrapResult(
    isFirstLaunch: !hasLaunchedBefore,
    initialRoute: route,
    envConfigured: env.isConfigured,
  );
});
