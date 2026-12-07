import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_icons.dart';

enum ZunoButtonVariant { primary, secondary, text }

/// Custom Zuno button: tone shift + 0.98 scale over 90ms on press, 48dp min
/// tap target, bold >=16sp label on Racing Red primary fill.
final class ZunoButton extends StatefulWidget {
  const ZunoButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ZunoButtonVariant.primary,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final ZunoButtonVariant variant;
  final bool fullWidth;

  @override
  State<ZunoButton> createState() => _ZunoButtonState();
}

final class _ZunoButtonState extends State<ZunoButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final enabled = widget.onPressed != null;
    final reduceMotion = ZunoMotion.reduceMotionOf(context);

    final (bg, fg, borderColor) = switch (widget.variant) {
      ZunoButtonVariant.primary => (
        _pressed ? colors.accentPressed : colors.accent,
        colors.onAccent,
        Colors.transparent,
      ),
      ZunoButtonVariant.secondary => (
        _pressed ? colors.surface2 : colors.surface1,
        colors.text,
        colors.line,
      ),
      ZunoButtonVariant.text => (
        _pressed ? colors.surface1 : Colors.transparent,
        colors.text,
        Colors.transparent,
      ),
    };

    final child = AnimatedScale(
      scale: (_pressed && enabled && !reduceMotion)
          ? ZunoMotion.pressedScale
          : 1.0,
      duration: ZunoMotion.instant,
      curve: ZunoMotion.curveOut,
      child: AnimatedContainer(
        duration: ZunoMotion.instant,
        constraints: const BoxConstraints(minHeight: ZunoSpacing.minTapTarget),
        width: widget.fullWidth ? double.infinity : null,
        padding: const EdgeInsets.symmetric(
          horizontal: ZunoSpacing.s16,
          vertical: ZunoSpacing.s12,
        ),
        decoration: BoxDecoration(
          color: enabled ? bg : bg.withValues(alpha: 0.45),
          borderRadius: ZunoRadius.smBorder,
          border: borderColor == Colors.transparent
              ? null
              : Border.all(
                  color: borderColor,
                  width: ZunoSpacing.borderHairline,
                ),
        ),
        alignment: Alignment.center,
        child: Text(
          widget.label,
          style: ZunoTextStyles.buttonLabel(
            enabled ? fg : fg.withValues(alpha: 0.5),
          ),
        ),
      ),
    );

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onPressed,
        onTapDown: enabled ? (_) => _setPressed(true) : null,
        onTapUp: enabled ? (_) => _setPressed(false) : null,
        onTapCancel: enabled ? () => _setPressed(false) : null,
        child: child,
      ),
    );
  }
}

/// Flat tonal surface card with hairline 1dp border and zero elevation shadow.
final class ZunoCard extends StatelessWidget {
  const ZunoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(ZunoSpacing.s16),
    this.elevatedTone = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool elevatedTone;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: elevatedTone ? colors.surface2 : colors.surface1,
        borderRadius: ZunoRadius.mdBorder,
        border: Border.all(
          color: colors.line,
          width: ZunoSpacing.borderHairline,
        ),
      ),
      child: child,
    );
  }
}

@immutable
final class ZunoNavItem {
  const ZunoNavItem({required this.label, required this.glyph});

  final String label;
  final ZunoIconGlyph glyph;
}

/// Custom dot-matrix bottom navigation bar with >=48dp tap targets and zero
/// default Material ripple.
final class ZunoBottomBar extends StatelessWidget {
  const ZunoBottomBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onSelect,
  });

  final List<ZunoNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface1,
        border: Border(
          top: BorderSide(
            color: colors.line,
            width: ZunoSpacing.borderHairline,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: <Widget>[
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _BottomBarTile(
                    item: items[i],
                    active: i == currentIndex,
                    onTap: () => onSelect(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _BottomBarTile extends StatelessWidget {
  const _BottomBarTile({
    required this.item,
    required this.active,
    required this.onTap,
  });

  final ZunoNavItem item;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final iconColor = active ? colors.text : colors.textSecondary;
    return Semantics(
      button: true,
      selected: active,
      label: item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: ZunoSpacing.minTapTarget,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              ZunoDotIcon(
                glyph: item.glyph,
                size: 21,
                color: iconColor,
                accentColor: active ? colors.accent : iconColor,
              ),
              const SizedBox(height: ZunoSpacing.s4),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: ZunoTextStyles.labelMono(
                  active ? colors.text : colors.textSecondary,
                ).copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
