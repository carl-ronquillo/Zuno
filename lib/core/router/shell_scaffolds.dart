import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_icons.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';
import 'package:zuno/core/widgets/sync_indicator.dart';
import 'package:zuno/core/widgets/zuno_components.dart';

/// Primary user navigation shell (Today, Plan, Food, Progress, Coach).
final class UserShellScaffold extends StatelessWidget {
  const UserShellScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const List<ZunoNavItem> _items = <ZunoNavItem>[
    ZunoNavItem(label: 'TODAY', glyph: ZunoIconGlyph.home),
    ZunoNavItem(label: 'PLAN', glyph: ZunoIconGlyph.plan),
    ZunoNavItem(label: 'FOOD', glyph: ZunoIconGlyph.food),
    ZunoNavItem(label: 'STATS', glyph: ZunoIconGlyph.progress),
    ZunoNavItem(label: 'COACH', glyph: ZunoIconGlyph.coach),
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
            const ZunoLogoMark(
              pitch: 4,
              dotDiameter: 2.4,
              heroTag: ZunoLogoMark.defaultHeroTag,
            ),
            const SizedBox(width: ZunoSpacing.s12),
            Text('ZUNO', style: ZunoTextStyles.displayMedium(colors.text)),
          ],
        ),
        actions: <Widget>[
          const SyncStatusDot(),
          Semantics(
            button: true,
            label: 'Settings',
            child: GestureDetector(
              key: const Key('zuno_settings_button'),
              behavior: HitTestBehavior.opaque,
              onTap: () => context.push('/settings'),
              child: const SizedBox(
                width: ZunoSpacing.minTapTarget,
                height: ZunoSpacing.minTapTarget,
                child: Center(
                  child: ZunoDotIcon(glyph: ZunoIconGlyph.settings, size: 21),
                ),
              ),
            ),
          ),
          const SizedBox(width: ZunoSpacing.s8),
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

/// Admin-only navigation shell (Dashboard, Approvals, Users, Controls).
final class AdminShellScaffold extends StatelessWidget {
  const AdminShellScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const List<ZunoNavItem> _items = <ZunoNavItem>[
    ZunoNavItem(label: 'DASH', glyph: ZunoIconGlyph.dashboard),
    ZunoNavItem(label: 'QUEUE', glyph: ZunoIconGlyph.approvals),
    ZunoNavItem(label: 'USERS', glyph: ZunoIconGlyph.users),
    ZunoNavItem(label: 'CTRL', glyph: ZunoIconGlyph.controls),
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
            const ZunoLogoMark(pitch: 4, dotDiameter: 2.4),
            const SizedBox(width: ZunoSpacing.s12),
            Text('ZUNO ADMIN', style: ZunoTextStyles.headingLarge(colors.text)),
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
