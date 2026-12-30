import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/repositories/session_repository.dart';

/// Prominent resume card displayed at the top of Home whenever the user has
/// an active unfinished workout saved on device.
final class ActiveWorkoutResumeBanner extends StatelessWidget {
  const ActiveWorkoutResumeBanner({
    super.key,
    required this.activeWorkout,
    required this.now,
    required this.onResume,
    required this.onDiscard,
  });

  final ActiveWorkoutSummary activeWorkout;
  final DateTime now;
  final VoidCallback onResume;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final elapsedMin = now
        .difference(activeWorkout.session.startedAt)
        .inMinutes
        .clamp(0, 999);

    return Container(
      padding: const EdgeInsets.all(ZunoSpacing.s16),
      decoration: BoxDecoration(
        color: colors.accent.withValues(alpha: colors.isDark ? 0.16 : 0.09),
        borderRadius: ZunoRadius.mdBorder,
        border: Border.all(color: colors.accent, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: colors.accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'WORKOUT IN PROGRESS',
                style: ZunoTextStyles.labelMono(colors.accentText)
                    .copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              Text(
                '${elapsedMin}m',
                style: ZunoTextStyles.labelMono(colors.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            activeWorkout.session.title,
            style: ZunoTextStyles.headingLarge(colors.text),
          ),
          const SizedBox(height: 2),
          Text(
            '${activeWorkout.completedSets} of ${activeWorkout.totalTargetSets} sets logged • Your progress is safely saved',
            style: ZunoTextStyles.bodyMedium(colors.textSecondary),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Row(
            children: <Widget>[
              Expanded(
                flex: 2,
                child: ZunoButton(
                  label: 'Resume Workout',
                  icon: Icons.play_arrow_rounded,
                  compact: true,
                  onPressed: onResume,
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Expanded(
                child: ZunoButton(
                  label: 'Discard',
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: onDiscard,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Bespoke geometric Olympic weight-plate arcs and subtle top-right studio glow
/// for the Home hero card.
final class AthleticHeroBackdropPainter extends CustomPainter {
  const AthleticHeroBackdropPainter({
    required this.accent,
    required this.isDark,
  });

  final Color accent;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.92, size.height * 0.18);
    canvas.drawCircle(
      center,
      size.width * 0.52,
      Paint()
        ..shader =
            RadialGradient(
              colors: <Color>[
                accent.withValues(alpha: isDark ? 0.16 : 0.10),
                accent.withValues(alpha: 0),
              ],
            ).createShader(
              Rect.fromCircle(center: center, radius: size.width * 0.52),
            ),
    );
    final ringPaint = Paint()
      ..color = (isDark ? Colors.white : accent).withValues(
        alpha: isDark ? 0.045 : 0.055,
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0;
    canvas.drawCircle(center, 58, ringPaint);
    canvas.drawCircle(center, 92, ringPaint..strokeWidth = 2.0);
  }

  @override
  bool shouldRepaint(covariant AthleticHeroBackdropPainter oldDelegate) =>
      oldDelegate.accent != accent || oldDelegate.isDark != isDark;
}
