import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/router/app_router.dart';
import 'package:zuno/core/theme/zuno_theme.dart';
import 'package:zuno/features/coach/side_coach_sheet.dart';
import 'package:zuno/features/workout/overlay_timer_entry.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: ZunoApp()));
}

/// Separate Android overlay engine entrypoint for `flutter_overlay_window`.
@pragma('vm:entry-point')
void overlayMain() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FloatingOverlayTimerApp());
}

final class ZunoApp extends ConsumerWidget {
  const ZunoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Zuno',
      debugShowCheckedModeBanner: false,
      theme: ZunoTheme.light(),
      darkTheme: ZunoTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();
        return ListenableBuilder(
          listenable: router.routerDelegate,
          builder: (context, _) {
            final uri = router.routerDelegate.currentConfiguration.uri;
            return UnoSideCoachOverlay(
              currentRoute: uri.path,
              child: child,
            );
          },
        );
      },
    );
  }
}
