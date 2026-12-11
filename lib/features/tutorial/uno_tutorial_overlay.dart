import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_equipment_icon.dart';
import 'package:zuno/core/widgets/uno_tv_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';

const String kUnoTutorialSeenKey = 'zuno_uno_tutorial_seen_v1';

/// Shows Uno's first-use interactive app guide if the user has not completed it
/// yet. Also callable directly whenever the user replays the guide.
Future<void> showUnoTutorialIfNeeded(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  final seen = prefs.getBool(kUnoTutorialSeenKey) ?? false;
  if (seen || !context.mounted) return;
  await showUnoTutorialDialog(context);
  await prefs.setBool(kUnoTutorialSeenKey, true);
}

Future<void> showUnoTutorialDialog(BuildContext context) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.72),
    builder: (ctx) => const _UnoTutorialDialog(),
  );
}

@immutable
final class _TutorialSlide {
  const _TutorialSlide({
    required this.bubble,
    required this.title,
    required this.pose,
    required this.bullets,
    required this.tipText,
    required this.icon,
    this.demoGlyph,
  });

  final String bubble;
  final String title;
  final UnoPose pose;
  final List<String> bullets;
  final String tipText;
  final IconData icon;
  final EquipmentGlyph? demoGlyph;
}

final class _UnoTutorialDialog extends StatefulWidget {
  const _UnoTutorialDialog();

  @override
  State<_UnoTutorialDialog> createState() => _UnoTutorialDialogState();
}

final class _UnoTutorialDialogState extends State<_UnoTutorialDialog> {
  int _page = 0;

  static const List<_TutorialSlide> _slides = <_TutorialSlide>[
    _TutorialSlide(
      bubble: "Hi! I'm Uno!",
      title: 'Welcome to Zuno',
      pose: UnoPose.idle,
      icon: Icons.waving_hand_rounded,
      bullets: <String>[
        'I peek out from the right edge of every screen so you can ask questions even mid-workout.',
        'Tap me or my speech bubble to open our quick side chat without losing your workout.',
        'Drag me up or down if I get in your way, or swipe me right to tuck me neatly aside.',
      ],
      tipText: 'Try tapping me anytime you need an exercise swap or meal idea.',
    ),
    _TutorialSlide(
      bubble: 'Start in 1 tap!',
      title: 'Home & Today\'s Workout',
      pose: UnoPose.pointing,
      icon: Icons.home_rounded,
      bullets: <String>[
        'Your Home tab always puts today\'s workout right at the top.',
        'Tap Start to jump right in, or tap Empty Workout if you want to train freestyle.',
        'Your weekly streak circles and daily calorie bar update automatically as you log.',
      ],
      tipText: 'Tap the calendar icon in the top bar anytime to see past workouts.',
    ),
    _TutorialSlide(
      bubble: 'Make it yours!',
      title: 'Edit Sets, Reps & Rest',
      pose: UnoPose.pointing,
      icon: Icons.fitness_center_rounded,
      demoGlyph: EquipmentGlyph.benchPress,
      bullets: <String>[
        'Open the Workouts tab to see all your workout days and switch weekly splits.',
        'Tap Edit on any day to rename it, reorder exercises, or change sets, rep ranges, and rest time.',
        'Short on time? Tap Quick on any day to build a faster 30-minute version.',
      ],
      tipText: 'Every change saves right to your phone even without internet.',
    ),
    _TutorialSlide(
      bubble: 'Mix kg & plates!',
      title: 'Log Sets Your Way',
      pose: UnoPose.thinking,
      icon: Icons.tune_rounded,
      demoGlyph: EquipmentGlyph.tbarLandmine,
      bullets: <String>[
        'During a workout, every set row is editable both before and after you check it off.',
        'Tap the unit pill (kg, plt, lbs) right on any row to mix kg, lbs, and plates freely!',
        'Tap a set number (1 -> W) to mark warm-up sets, or tap + Add Set for extra sets.',
      ],
      tipText: 'Each exercise remembers your favorite unit for next time.',
    ),
    _TutorialSlide(
      bubble: 'Watch the form!',
      title: 'Animated Demos & 3D Body',
      pose: UnoPose.pointing,
      icon: Icons.accessibility_new_rounded,
      demoGlyph: EquipmentGlyph.cablePulley,
      bullets: <String>[
        'Every exercise includes a live Form Demo showing the movement and gym equipment.',
        'Tap any demo to pause it, or switch to 0.5x slow motion to study the form carefully.',
        'In the Exercises tab, tap directly on the 3D Male or Female body to find exercises for that muscle.',
      ],
      tipText: 'You can switch between Male and Female 3D models anytime in Settings.',
    ),
    _TutorialSlide(
      bubble: "Let's get strong!",
      title: 'Food Diary & Progress',
      pose: UnoPose.happy,
      icon: Icons.insights_rounded,
      bullets: <String>[
        'In the Food tab, search Filipino dishes, scan barcodes, snap a meal photo, or copy yesterday.',
        'In Progress, watch your strength grow over time and see which muscles are fresh or tired.',
        'Need this guide again later? Open Settings and tap Replay Uno\'s App Guide.',
      ],
      tipText: 'You\'re all set! Let\'s crush your first workout.',
    ),
  ];

  void _next() {
    unawaited(HapticFeedback.selectionClick());
    if (_page < _slides.length - 1) {
      setState(() => _page++);
    } else {
      Navigator.of(context).pop();
    }
  }

  void _back() {
    if (_page > 0) {
      unawaited(HapticFeedback.selectionClick());
      setState(() => _page--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final slide = _slides[_page];
    final isLast = _page == _slides.length - 1;

    return Dialog(
      backgroundColor: colors.background,
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: colors.line),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(ZunoSpacing.s24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Top bar: step indicator + Skip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'App Guide • ${_page + 1} of ${_slides.length}',
                    style: ZunoTextStyles.bodyMedium(
                      colors.textSecondary,
                    ).copyWith(fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                  if (!isLast)
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Text(
                          'Skip',
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ).copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s12),
              // Animated 2D Uno + Speech Bubble right around Uno's head
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  UnoTvMascot(pose: slide.pose, size: 102),
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: UnoSpeechBubble(
                      text: slide.bubble,
                      tailOnBottomRight: false,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s12),
              // Title with matching visual icon
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (slide.demoGlyph != null)
                    ExerciseEquipmentIcon(
                      slug: slide.demoGlyph == EquipmentGlyph.tbarLandmine
                          ? 't-bar'
                          : (slide.demoGlyph == EquipmentGlyph.cablePulley
                                ? 'cable'
                                : 'bench'),
                      equipment: slide.demoGlyph == EquipmentGlyph.cablePulley
                          ? 'cable'
                          : 'barbell',
                      size: 34,
                    )
                  else
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: colors.accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(slide.icon, color: colors.accent, size: 19),
                    ),
                  const SizedBox(width: ZunoSpacing.s8),
                  Flexible(
                    child: Text(
                      slide.title,
                      style: ZunoTextStyles.headingLarge(colors.text),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s16),
              // Clear plain-English bullet steps
              for (final b in slide.bullets)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.check_circle_rounded,
                          size: 17,
                          color: colors.positive,
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          b,
                          style: ZunoTextStyles.bodyMedium(colors.text),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 6),
              // Highlight tip box
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colors.surface2,
                  borderRadius: ZunoRadius.smBorder,
                  border: Border.all(color: colors.line),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.lightbulb_outline_rounded,
                      size: 17,
                      color: colors.accent,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        slide.tipText,
                        style: ZunoTextStyles.bodyMedium(
                          colors.textSecondary,
                        ).copyWith(fontSize: 12.5),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ZunoSpacing.s16),
              // Step dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  for (var i = 0; i < _slides.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _page ? 20 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: i == _page ? colors.accent : colors.line,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s16),
              // Back / Next buttons
              Row(
                children: <Widget>[
                  if (_page > 0) ...<Widget>[
                    Expanded(
                      child: ZunoButton(
                        label: 'Back',
                        compact: true,
                        variant: ZunoButtonVariant.secondary,
                        onPressed: _back,
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                  ],
                  Expanded(
                    flex: 2,
                    child: ZunoButton(
                      label: isLast ? "Let's Go!" : 'Next',
                      icon: isLast
                          ? Icons.rocket_launch_rounded
                          : Icons.arrow_forward_rounded,
                      compact: true,
                      onPressed: _next,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
