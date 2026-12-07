import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/router/shell_scaffolds.dart';
import 'package:zuno/features/settings/settings_shell_screen.dart';
import 'package:zuno/features/splash/launch_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Application router shell wired for Splash, Auth, User tabs, and Admin tabs.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const LaunchScreen(),
        ),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const FeaturePlaceholderScreen(
            title: 'SIGN IN',
            subtitle: 'Auth flow ships in Phase 2.',
            phaseLabel: 'PHASE 2',
          ),
        ),
      ),
      GoRoute(
        path: '/settings',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const SettingsShellScreen(),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return UserShellScaffold(navigationShell: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/today',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'TODAY',
                    subtitle: 'Session checklist and week strip land in Phases 4 to 5.',
                    phaseLabel: 'PHASE 0 SCAFFOLD',
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/plan',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'PLAN',
                    subtitle: 'Split picker, day editor, and muscle browser land in Phase 4.',
                    phaseLabel: 'PHASE 4',
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/food',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'FOOD',
                    subtitle: 'Diary, USDA search, barcode, and photo estimate land in Phases 7 to 8.',
                    phaseLabel: 'PHASE 7',
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/progress',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'PROGRESS',
                    subtitle: 'Strength e1RM, weekly volume, and check-ins land in Phase 6.',
                    phaseLabel: 'PHASE 6',
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/coach',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'COACH',
                    subtitle: 'AI coach chat with Uno avatar lands in Phase 8.',
                    phaseLabel: 'PHASE 8',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdminShellScaffold(navigationShell: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/admin/dashboard',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'ADMIN DASHBOARD',
                    subtitle: 'Aggregated usage metrics land in Phase 2.',
                    phaseLabel: 'PHASE 2 ADMIN',
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/admin/approvals',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'APPROVALS QUEUE',
                    subtitle: 'Pending account review lands in Phase 2.',
                    phaseLabel: 'PHASE 2 ADMIN',
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/admin/users',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'USERS',
                    subtitle: 'Account search and moderation land in Phase 2.',
                    phaseLabel: 'PHASE 2 ADMIN',
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/admin/controls',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const FeaturePlaceholderScreen(
                    title: 'CONTROLS',
                    subtitle: 'AI caps, provider chain, and audit log land in Phase 2.',
                    phaseLabel: 'PHASE 2 ADMIN',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
