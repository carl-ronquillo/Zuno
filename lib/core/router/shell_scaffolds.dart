import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/sync_indicator.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_fitness_logo.dart';

/// Primary user navigation shell (Home, Workouts, Exercises, Food, Progress).
/// Coach Uno is available globally from the side edge on every user screen.
final class UserShellScaffold extends StatelessWidget {
  const UserShellScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const List<ZunoNavItem> _items = <ZunoNavItem>[
    ZunoNavItem(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    ZunoNavItem(
      label: 'Workouts',
      icon: Icons.fitness_center_outlined,
      activeIcon: Icons.fitness_center_rounded,
    ),
    ZunoNavItem(
      label: 'Exercises',
      icon: Icons.accessibility_new_outlined,
      activeIcon: Icons.accessibility_new_rounded,
    ),
    ZunoNavItem(
      label: 'Food',
      icon: Icons.restaurant_outlined,
      activeIcon: Icons.restaurant_rounded,
    ),
    ZunoNavItem(
      label: 'Progress',
      icon: Icons.insights_outlined,
      activeIcon: Icons.insights_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        titleSpacing: ZunoSpacing.s16,
        title: Row(
          children: <Widget>[
            const ZunoFitnessLogo(
              size: 32,
              heroTag: ZunoFitnessLogo.defaultHeroTag,
            ),
            const SizedBox(width: ZunoSpacing.s12),
            Text('ZUNO', style: ZunoTextStyles.displayMedium(colors.text)),
          ],
        ),
        actions: <Widget>[
          const SyncStatusDot(),
          Semantics(
            button: true,
            label: 'Workout calendar',
            child: GestureDetector(
              key: const Key('zuno_calendar_button'),
              behavior: HitTestBehavior.opaque,
              onTap: () => context.push('/calendar'),
              child: SizedBox(
                width: ZunoSpacing.minTapTarget,
                height: ZunoSpacing.minTapTarget,
                child: Center(
                  child: Icon(
                    Icons.calendar_month_rounded,
                    size: 22,
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ),
          ),
          Semantics(
            button: true,
            label: 'Settings',
            child: GestureDetector(
              key: const Key('zuno_settings_button'),
              behavior: HitTestBehavior.opaque,
              onTap: () => context.push('/settings'),
              child: SizedBox(
                width: ZunoSpacing.minTapTarget,
                height: ZunoSpacing.minTapTarget,
                child: Center(
                  child: Icon(
                    Icons.settings_rounded,
                    size: 22,
                    color: colors.text,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: ZunoSpacing.s4),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(ZunoSpacing.borderHairline),
          child: Container(
            height: ZunoSpacing.borderHairline,
            color: colors.line,
          ),
        ),
      ),
      body: navigationShell,
      bottomNavigationBar: ZunoBottomBar(
        items: _items,
        currentIndex: navigationShell.currentIndex,
        onSelect: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}

/// Admin-only navigation shell (Overview, Approvals, Users, Controls).
final class AdminShellScaffold extends StatelessWidget {
  const AdminShellScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const List<ZunoNavItem> _items = <ZunoNavItem>[
    ZunoNavItem(
      label: 'Overview',
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard_rounded,
    ),
    ZunoNavItem(
      label: 'Approvals',
      icon: Icons.how_to_reg_outlined,
      activeIcon: Icons.how_to_reg_rounded,
    ),
    ZunoNavItem(
      label: 'Users',
      icon: Icons.group_outlined,
      activeIcon: Icons.group_rounded,
    ),
    ZunoNavItem(
      label: 'Controls',
      icon: Icons.tune_outlined,
      activeIcon: Icons.tune_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        titleSpacing: ZunoSpacing.s16,
        title: Row(
          children: <Widget>[
            const ZunoFitnessLogo(size: 30),
            const SizedBox(width: ZunoSpacing.s12),
            Text('Zuno Admin', style: ZunoTextStyles.headingLarge(colors.text)),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(ZunoSpacing.borderHairline),
          child: Container(
            height: ZunoSpacing.borderHairline,
            color: colors.line,
          ),
        ),
      ),
      body: navigationShell,
      bottomNavigationBar: ZunoBottomBar(
        items: _items,
        currentIndex: navigationShell.currentIndex,
        onSelect: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}
