import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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
        return _RouteAwareCoachHost(router: router, child: child);
      },
    );
  }
}

final class _RouteAwareCoachHost extends StatefulWidget {
  const _RouteAwareCoachHost({required this.router, required this.child});

  final GoRouter router;
  final Widget child;

  @override
  State<_RouteAwareCoachHost> createState() => _RouteAwareCoachHostState();
}

final class _RouteAwareCoachHostState extends State<_RouteAwareCoachHost> {
  String _currentPath = '/';

  @override
  void initState() {
    super.initState();
    _currentPath = _readPath();
    widget.router.routerDelegate.addListener(_onRouteChanged);
  }

  @override
  void didUpdateWidget(covariant _RouteAwareCoachHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.router != widget.router) {
      oldWidget.router.routerDelegate.removeListener(_onRouteChanged);
      widget.router.routerDelegate.addListener(_onRouteChanged);
    }
  }

  String _readPath() {
    final config = widget.router.routerDelegate.currentConfiguration;
    return config.isEmpty ? '/' : config.uri.path;
  }

  void _onRouteChanged() {
    final nextPath = _readPath();
    if (nextPath == _currentPath) return;
    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.transientCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted && _currentPath != nextPath) {
          setState(() => _currentPath = nextPath);
        }
      });
    } else if (mounted) {
      setState(() => _currentPath = nextPath);
    }
  }

  @override
  void dispose() {
    widget.router.routerDelegate.removeListener(_onRouteChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UnoSideCoachOverlay(
      currentRoute: _currentPath,
      child: widget.child,
    );
  }
}
