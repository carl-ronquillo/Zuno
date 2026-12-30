import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/sync/sync_engine.dart';
import 'package:zuno/features/tutorial/uno_tutorial_overlay.dart';
import 'package:zuno/main.dart';

final class _FakeSyncEngine extends SyncEngine {
  @override
  SyncStatus build() =>
      const SyncStatus(phase: SyncPhase.synced, pendingCount: 0);

  @override
  Future<void> flushOutbox() async {}
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{
      kUnoTutorialSeenKey: true,
    });
  });

  testWidgets('launch sequence completes and navigates into user shell', (
    tester,
  ) async {
    final db = ZunoDatabase.inMemory();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          zunoDatabaseProvider.overrideWithValue(db),
          syncEngineProvider.overrideWith(_FakeSyncEngine.new),
          bootstrapProvider.overrideWith(
            (ref) async => const BootstrapResult(
              isFirstLaunch: true,
              initialRoute: '/today',
              envConfigured: false,
            ),
          ),
        ],
        child: const ZunoApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('TAP TO SKIP'), findsNothing);

    // Advance past full first-launch sequence (3.8s) and page transition.
    await tester.pump(const Duration(milliseconds: 1400));
    expect(find.text('TAP TO SKIP'), findsNothing);
    await tester.pump(const Duration(milliseconds: 2600));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Workouts'), findsOneWidget);
    expect(find.text('Exercises'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);

    // Open Settings and toggle Light theme.
    await tester.tap(find.byKey(const Key('zuno_settings_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('SETTINGS'), findsOneWidget);
    await tester.tap(find.text('Light'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(db.close);
  });

  testWidgets('launch sequence honors system reduce motion', (tester) async {
    final db = ZunoDatabase.inMemory();

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: ProviderScope(
          overrides: [
            zunoDatabaseProvider.overrideWithValue(db),
            syncEngineProvider.overrideWith(_FakeSyncEngine.new),
            bootstrapProvider.overrideWith(
              (ref) async => const BootstrapResult(
                isFirstLaunch: true,
                initialRoute: '/today',
                envConfigured: false,
              ),
            ),
          ],
          child: const ZunoApp(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Home'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(db.close);
  });

  testWidgets('first-use Uno app tutorial displays on fresh install', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final db = ZunoDatabase.inMemory();

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: ProviderScope(
          overrides: [
            zunoDatabaseProvider.overrideWithValue(db),
            syncEngineProvider.overrideWith(_FakeSyncEngine.new),
            bootstrapProvider.overrideWith(
              (ref) async => const BootstrapResult(
                isFirstLaunch: true,
                initialRoute: '/today',
                envConfigured: false,
              ),
            ),
          ],
          child: const ZunoApp(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Welcome to Zuno'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Welcome to Zuno'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(db.close);
  });
}
