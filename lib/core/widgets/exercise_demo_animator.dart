import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_demo_painters.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

/// Live animated 2D exercise demonstration showing how the movement works
/// alongside the matching moving gym equipment (bench, T-bar, cable tower,
/// barbell, dumbbells, leg press, pull-up bar, etc.).
///
/// Includes live tempo cues ("Lower with control", "Full stretch", "Drive up"),
/// Play/Pause tap, and 0.5x Slow-Mo mode.
final class ExerciseDemoAnimator extends ConsumerStatefulWidget {
  const ExerciseDemoAnimator({
    super.key,
    required this.slug,
    required this.equipment,
    required this.primaryMuscle,
    this.height = 190,
    this.compact = false,
  });

  final String slug;
  final String equipment;
  final String primaryMuscle;
  final double height;
  final bool compact;

  @override
  ConsumerState<ExerciseDemoAnimator> createState() =>
      _ExerciseDemoAnimatorState();
}

final class _ExerciseDemoAnimatorState
    extends ConsumerState<ExerciseDemoAnimator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _paused = false;
  bool _slowMo = false;

  static const Duration _normalDuration = Duration(milliseconds: 2800);
  static const Duration _slowDuration = Duration(milliseconds: 5200);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _normalDuration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncRunning();
  }

  void _syncRunning() {
    final reduce = ZunoMotion.reduceMotionOf(context);
    if (reduce || _paused) {
      _controller.stop();
      if (reduce) _controller.value = 0.72;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  void _togglePause() {
    setState(() => _paused = !_paused);
    _syncRunning();
  }

  void _toggleSlowMo() {
    setState(() => _slowMo = !_slowMo);
    final pos = _controller.value;
    _controller.duration = _slowMo ? _slowDuration : _normalDuration;
    if (!_paused && !ZunoMotion.reduceMotionOf(context)) {
      _controller
        ..value = pos
        ..repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final gender = ref.watch(bodyModelGenderProvider);
    final pattern = resolveExerciseMotion(
      slug: widget.slug,
      equipment: widget.equipment,
      primaryMuscle: widget.primaryMuscle,
    );

    return Container(
      height: widget.height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surface2,
        borderRadius: ZunoRadius.mdBorder,
        border: Border.all(color: colors.line),
      ),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _togglePause,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final p = biomechanicalProgress(_controller.value);
                  return CustomPaint(
                    painter: ExerciseDemoPainter(
                      pattern: pattern,
                      equipment: widget.equipment.toLowerCase(),
                      p: p,
                      isFemale: gender == 'female',
                      isDark: colors.isDark,
                      accent: colors.accent,
                      bodyColor: colors.text,
                      equipmentColor: colors.textSecondary,
                      gridColor: colors.line,
                    ),
                  );
                },
              ),
            ),
          ),
          // Live tempo phase badge at bottom-left
          Positioned(
            left: 10,
            bottom: 8,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final label = _paused
                    ? 'Paused (tap to play)'
                    : phaseLabelForRep(_controller.value, pattern);
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surface1.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colors.line),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: _paused ? colors.textSecondary : colors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        label,
                        style: ZunoTextStyles.bodyMedium(
                          colors.text,
                        ).copyWith(fontSize: 11.5, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          // Play/Pause + Slow-Mo controls at top-right
          if (!widget.compact)
            Positioned(
              right: 8,
              top: 8,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _MiniOverlayBtn(
                    label: _slowMo ? '0.5x' : '1x',
                    active: _slowMo,
                    onTap: _toggleSlowMo,
                  ),
                  const SizedBox(width: 6),
                  _MiniOverlayBtn(
                    icon: _paused
                        ? Icons.play_arrow_rounded
                        : Icons.pause_rounded,
                    active: false,
                    onTap: _togglePause,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

final class _MiniOverlayBtn extends StatelessWidget {
  const _MiniOverlayBtn({
    this.label,
    this.icon,
    required this.active,
    required this.onTap,
  });

  final String? label;
  final IconData? icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: active ? colors.accent : colors.surface1.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: active ? colors.accent : colors.line),
        ),
        alignment: Alignment.center,
        child: icon != null
            ? Icon(
                icon,
                size: 16,
                color: active ? colors.onAccent : colors.text,
              )
            : Text(
                label ?? '',
                style: ZunoTextStyles.bodyMedium(
                  active ? colors.onAccent : colors.text,
                ).copyWith(fontSize: 11.5, fontWeight: FontWeight.w700),
              ),
      ),
    );
  }
}
