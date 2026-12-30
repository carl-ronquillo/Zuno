import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_icons.dart';

enum ZunoButtonVariant { primary, secondary, text }

/// Custom tactile Zuno button: tone shift + subtle press scale, >=48dp min
/// tap target (or 40dp when [compact]), optional leading [icon].
final class ZunoButton extends StatefulWidget {
  const ZunoButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ZunoButtonVariant.primary,
    this.fullWidth = true,
    this.icon,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final ZunoButtonVariant variant;
  final bool fullWidth;
  final IconData? icon;
  final bool compact;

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

    final effectiveFg = enabled ? fg : fg.withValues(alpha: 0.5);
    final labelStyle = widget.compact
        ? ZunoTextStyles.bodyMedium(effectiveFg)
              .copyWith(fontWeight: FontWeight.w700)
        : ZunoTextStyles.buttonLabel(effectiveFg);

    final child = AnimatedScale(
      scale: (_pressed && enabled && !reduceMotion)
          ? ZunoMotion.pressedScale
          : 1.0,
      duration: ZunoMotion.instant,
      curve: Curves.easeOutBack,
      child: AnimatedContainer(
        duration: ZunoMotion.instant,
        constraints: BoxConstraints(
          minHeight: widget.compact ? 42 : ZunoSpacing.minTapTarget,
        ),
        width: widget.fullWidth ? double.infinity : null,
        padding: EdgeInsets.symmetric(
          horizontal: widget.compact ? ZunoSpacing.s12 : ZunoSpacing.s16,
          vertical: widget.compact ? ZunoSpacing.s8 : ZunoSpacing.s12,
        ),
        decoration: BoxDecoration(
          color: enabled ? bg : bg.withValues(alpha: 0.45),
          borderRadius: ZunoRadius.smBorder,
          boxShadow:
              widget.variant == ZunoButtonVariant.primary &&
                  enabled &&
                  !_pressed
              ? <BoxShadow>[
                  BoxShadow(
                    color: colors.accent.withValues(alpha: 0.28),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
          border: borderColor == Colors.transparent
              ? null
              : Border.all(
                  color: borderColor,
                  width: ZunoSpacing.borderHairline,
                ),
        ),
        alignment: Alignment.center,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (widget.icon != null) ...<Widget>[
                Icon(
                  widget.icon,
                  size: widget.compact ? 17 : 20,
                  color: effectiveFg,
                ),
                const SizedBox(width: ZunoSpacing.s8),
              ],
              Text(
                widget.label,
                maxLines: 1,
                softWrap: false,
                style: labelStyle,
              ),
            ],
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
        onTap: enabled
            ? () {
                unawaited(HapticFeedback.selectionClick());
                widget.onPressed?.call();
              }
            : null,
        onTapDown: enabled ? (_) => _setPressed(true) : null,
        onTapUp: enabled ? (_) => _setPressed(false) : null,
        onTapCancel: enabled ? () => _setPressed(false) : null,
        child: child,
      ),
    );
  }
}

/// Clean tonal surface card with hairline 1dp border and tactile press scale.
final class ZunoCard extends StatefulWidget {
  const ZunoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(ZunoSpacing.s16),
    this.elevatedTone = false,
    this.borderColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool elevatedTone;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  State<ZunoCard> createState() => _ZunoCardState();
}

final class _ZunoCardState extends State<ZunoCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final reduce = ZunoMotion.reduceMotionOf(context);
    final box = AnimatedContainer(
      duration: ZunoMotion.instant,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.elevatedTone ? colors.surface2 : colors.surface1,
        borderRadius: ZunoRadius.mdBorder,
        border: Border.all(
          color: _pressed
              ? colors.accent.withValues(alpha: 0.65)
              : (widget.borderColor ?? colors.line),
          width: ZunoSpacing.borderHairline,
        ),
      ),
      child: widget.child,
    );
    if (widget.onTap == null) return box;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        unawaited(HapticFeedback.selectionClick());
        widget.onTap?.call();
      },
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: (_pressed && !reduce) ? 0.982 : 1.0,
        duration: ZunoMotion.instant,
        curve: Curves.easeOutCubic,
        child: box,
      ),
    );
  }
}

/// Clean pill filter chip for muscle groups, equipment, effort, and quick choices
/// with tactile press squash & spring follow-through.
final class ZunoPillChip extends StatefulWidget {
  const ZunoPillChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  State<ZunoPillChip> createState() => _ZunoPillChipState();
}

final class _ZunoPillChipState extends State<ZunoPillChip> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final reduce = ZunoMotion.reduceMotionOf(context);
    final fg = widget.selected ? colors.onAccent : colors.text;
    return Semantics(
      button: true,
      selected: widget.selected,
      label: widget.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          unawaited(HapticFeedback.selectionClick());
          widget.onTap();
        },
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: (_pressed && !reduce) ? 0.94 : 1.0,
          duration: ZunoMotion.instant,
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: ZunoMotion.fast,
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: widget.selected ? colors.accent : colors.surface1,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: widget.selected ? colors.accent : colors.line,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (widget.icon != null) ...<Widget>[
                  Icon(widget.icon, size: 15, color: fg),
                  const SizedBox(width: 6),
                ],
                Text(
                  widget.label,
                  style: ZunoTextStyles.bodyMedium(fg).copyWith(
                    fontWeight: widget.selected
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Clean plain-English section title with optional right-side action link.
final class ZunoSectionHeader extends StatelessWidget {
  const ZunoSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: ZunoTextStyles.headingMedium(colors.text)),
              if (subtitle != null) ...<Widget>[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
              ],
            ],
          ),
        ),
        if (actionLabel != null && onAction != null)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onAction,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Text(
                actionLabel!,
                style: ZunoTextStyles.bodyMedium(colors.accentText)
                    .copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ),
      ],
    );
  }
}

@immutable
final class ZunoNavItem {
  const ZunoNavItem({
    required this.label,
    this.icon,
    this.activeIcon,
    this.glyph,
  });

  final String label;
  final IconData? icon;
  final IconData? activeIcon;
  final ZunoIconGlyph? glyph;
}

/// Accessible bottom navigation bar with crisp icons, active Racing Red
/// pill indicator, readable labels, and >=48dp tap targets.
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
          height: 68,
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
    final iconColor = active ? colors.accent : colors.textSecondary;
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
              AnimatedScale(
                scale: active ? 1.08 : 1.0,
                duration: ZunoMotion.fast,
                curve: Curves.easeOutBack,
                child: AnimatedContainer(
                  duration: ZunoMotion.fast,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? colors.accent.withValues(alpha: 0.16)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: item.icon != null
                      ? Icon(
                          active ? (item.activeIcon ?? item.icon) : item.icon,
                          size: 23,
                          color: iconColor,
                        )
                      : ZunoDotIcon(
                          glyph: item.glyph ?? ZunoIconGlyph.home,
                          size: 21,
                          color: active ? colors.text : colors.textSecondary,
                          accentColor: active
                              ? colors.accent
                              : colors.textSecondary,
                        ),
                ),
              ),
              const SizedBox(height: 3),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    item.label,
                    maxLines: 1,
                    softWrap: false,
                    style:
                        ZunoTextStyles.bodyMedium(
                          active ? colors.text : colors.textSecondary,
                        ).copyWith(
                          fontSize: 11.5,
                          fontWeight: active
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
