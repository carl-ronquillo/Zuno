import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/router/app_router.dart';
import 'package:zuno/core/theme/zuno_theme.dart';
import 'package:zuno/features/coach/side_coach_sheet.dart';
import 'package:zuno/features/tutorial/uno_tutorial_overlay.dart';
import 'package:zuno/features/workout/overlay_timer_entry.dart';
import 'package:zuno/features/workout/rest_timer_controller.dart';

Future<void> _hideBottomNavBar() async {
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
    overlays: <SystemUiOverlay>[SystemUiOverlay.top],
  );
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(_hideBottomNavBar());
  runApp(const ProviderScope(child: ZunoApp()));
}

/// Separate Android overlay engine entrypoint for `flutter_overlay_window`.
@pragma('vm:entry-point')
void overlayMain() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FloatingOverlayTimerApp());
}

final class ZunoApp extends ConsumerStatefulWidget {
  const ZunoApp({super.key});

  @override
  ConsumerState<ZunoApp> createState() => _ZunoAppState();
}

final class _ZunoAppState extends ConsumerState<ZunoApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_hideBottomNavBar());
      unawaited(ref.read(restTimerProvider.notifier).hideOverlay());
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(ref.read(restTimerProvider.notifier).onAppBackgrounded());
      // Archive current Uno conversation into history so next app open starts
      // with a clean empty chat while keeping past chats accessible in History.
      ref.read(coachActiveThreadProvider.notifier).resetForNewSession();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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

final class _RouteAwareCoachHost extends ConsumerStatefulWidget {
  const _RouteAwareCoachHost({required this.router, required this.child});

  final GoRouter router;
  final Widget child;

  @override
  ConsumerState<_RouteAwareCoachHost> createState() =>
      _RouteAwareCoachHostState();
}

final class _RouteAwareCoachHostState extends ConsumerState<_RouteAwareCoachHost> {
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
    final tourActive = ref.watch(
      unoTutorialControllerProvider.select((s) => s.isActive),
    );
    return Stack(
      children: <Widget>[
        UnoSideCoachOverlay(
          currentRoute: tourActive ? '/' : _currentPath,
          child: widget.child,
        ),
        if (tourActive)
          Positioned.fill(
            child: UnoLiveTutorialOverlay(router: widget.router),
          ),
      ],
    );
  }
}
