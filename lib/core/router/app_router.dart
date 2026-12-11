import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/router/shell_scaffolds.dart';
import 'package:zuno/features/admin/admin_approvals_screen.dart';
import 'package:zuno/features/admin/admin_controls_screen.dart';
import 'package:zuno/features/admin/admin_dashboard_screen.dart';
import 'package:zuno/features/admin/admin_users_screen.dart';
import 'package:zuno/features/auth/screens/account_status_screen.dart';
import 'package:zuno/features/auth/screens/forgot_password_screen.dart';
import 'package:zuno/features/auth/screens/login_screen.dart';
import 'package:zuno/features/auth/screens/otp_screen.dart';
import 'package:zuno/features/auth/screens/register_screen.dart';
import 'package:zuno/features/calendar/calendar_screen.dart';
import 'package:zuno/features/coach/coach_chat_screen.dart';
import 'package:zuno/features/coach/photo_estimate_screen.dart';
import 'package:zuno/features/exercises/exercise_detail_screen.dart';
import 'package:zuno/features/exercises/muscle_browser_screen.dart';
import 'package:zuno/features/legal/legal_viewer_screen.dart';
import 'package:zuno/features/nutrition/barcode_scanner_screen.dart';
import 'package:zuno/features/nutrition/food_search_screen.dart';
import 'package:zuno/features/nutrition/nutrition_screen.dart';
import 'package:zuno/features/nutrition/nutrition_targets_screen.dart';
import 'package:zuno/features/onboarding/onboarding_screen.dart';
import 'package:zuno/features/planner/day_editor_screen.dart';
import 'package:zuno/features/planner/planner_screen.dart';
import 'package:zuno/features/progress/progress_screen.dart';
import 'package:zuno/features/progress/weekly_checkin_screen.dart';
import 'package:zuno/features/settings/settings_shell_screen.dart';
import 'package:zuno/features/splash/launch_screen.dart';
import 'package:zuno/features/today/today_screen.dart';
import 'package:zuno/features/workout/exercise_logging_screen.dart';
import 'package:zuno/features/workout/session_checklist_screen.dart';
import 'package:zuno/features/workout/session_summary_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Full Zuno router wired across Splash, Auth, Onboarding, User Shell, Workout,
/// Nutrition, Analytics, Legal, Settings, and isolated Admin Shell.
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
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: '/register',
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const RegisterScreen(),
        ),
      ),
      GoRoute(
        path: '/otp',
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: OtpVerificationScreen(email: state.extra?.toString() ?? ''),
        ),
      ),
      GoRoute(
        path: '/waiting-approval',
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const AccountStatusScreen(),
        ),
      ),
      GoRoute(
        path: '/account-status',
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const AccountStatusScreen(),
        ),
      ),
      GoRoute(
        path: '/forgot-password',
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const OnboardingScreen(),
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
      GoRoute(
        path: '/legal/:type',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: LegalViewerScreen(
            docType: state.pathParameters['type'] ?? 'terms',
          ),
        ),
      ),
      GoRoute(
        path: '/calendar',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const CalendarScreen(),
        ),
      ),
      GoRoute(
        path: '/checkin',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const WeeklyCheckinScreen(),
        ),
      ),
      GoRoute(
        path: '/muscles',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const MuscleBrowserScreen(),
        ),
      ),
      GoRoute(
        path: '/coach',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const CoachChatScreen(),
        ),
      ),
      GoRoute(
        path: '/exercises/:slug',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: ExerciseDetailScreen(
            slug: state.pathParameters['slug'] ?? 'pec-deck',
          ),
        ),
      ),
      GoRoute(
        path: '/plan/day/:dayId',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: PlanDayEditorScreen(
            planDayId: state.pathParameters['dayId'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/workout/:sessionId',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: SessionChecklistScreen(
            sessionId: state.pathParameters['sessionId'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/workout/:sessionId/exercise/:sessionExerciseId',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: ExerciseLoggingScreen(
            sessionId: state.pathParameters['sessionId'] ?? '',
            sessionExerciseId: state.pathParameters['sessionExerciseId'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/workout/:sessionId/summary',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: SessionSummaryScreen(
            sessionId: state.pathParameters['sessionId'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/food/search',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: FoodSearchScreen(
            dateIso:
                state.uri.queryParameters['date'] ??
                DateTime.now().toIso8601String().substring(0, 10),
            mealType: state.uri.queryParameters['meal'] ?? 'lunch',
          ),
        ),
      ),
      GoRoute(
        path: '/food/barcode',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: BarcodeScannerScreen(
            dateIso:
                state.uri.queryParameters['date'] ??
                DateTime.now().toIso8601String().substring(0, 10),
          ),
        ),
      ),
      GoRoute(
        path: '/food/targets',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: const NutritionTargetsScreen(),
        ),
      ),
      GoRoute(
        path: '/food/photo',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
          key: state.pageKey,
          child: PhotoEstimateScreen(
            dateIso:
                state.uri.queryParameters['date'] ??
                DateTime.now().toIso8601String().substring(0, 10),
          ),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            UserShellScaffold(navigationShell: navigationShell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/today',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const TodayScreen(),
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
                  child: const PlannerScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/exercises-tab',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const MuscleBrowserScreen(embedded: true),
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
                  child: const NutritionScreen(),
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
                  child: const ProgressScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AdminShellScaffold(navigationShell: navigationShell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/admin/dashboard',
                pageBuilder: (context, state) => ZunoMotion.buildPage<void>(
                  key: state.pageKey,
                  child: const AdminDashboardScreen(),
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
                  child: const AdminApprovalsScreen(),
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
                  child: const AdminUsersScreen(),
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
                  child: const AdminControlsScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
