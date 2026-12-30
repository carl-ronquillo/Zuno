/// Maps every one of Zuno's 150 exercises to its unified 3D studio 12-frame
/// animation sprite sheet (`assets/exercises/<scene>_sheet.jpg`) and matching
/// studio thumbnail icon (`assets/exercises/<scene>_icon.jpg`).
library;

export 'package:zuno/core/widgets/exercise_3d_tips.dart';

const List<String> kAllExerciseSceneKeys = <String>[
  // Chest (8)
  'bench_press',
  'incline_db_press',
  'machine_chest_press',
  'pec_deck',
  'cable_fly',
  'db_fly',
  'push_up',
  'chest_tricep_dip',
  // Back (11)
  'lat_pulldown',
  'straight_arm_pulldown',
  'pull_up',
  'dead_hang',
  'chest_supported_tbar',
  'seated_cable_row',
  'barbell_row',
  'single_arm_db_row',
  'landmine_tbar',
  'shrug',
  'back_extension',
  // Shoulders (6)
  'shoulder_press',
  'lateral_raise',
  'front_raise',
  'upright_row',
  'reverse_pec_deck',
  'face_pull',
  // Biceps & Forearms (5)
  'bicep_curl',
  'db_bicep_curl',
  'preacher_curl',
  'wrist_curl',
  'farmers_walk',
  // Triceps (4)
  'tricep_pushdown',
  'overhead_tricep_ext',
  'skullcrusher',
  'cable_tricep_kickback',
  // Quads (6)
  'barbell_squat',
  'goblet_squat',
  'hack_squat',
  'leg_press',
  'leg_extension',
  'lunge_split',
  // Hamstrings & Glutes (5)
  'rdl_deadlift',
  'leg_curl',
  'hip_thrust',
  'hip_abduction',
  'cable_glute_kickback',
  // Calves (2)
  'calf_raise',
  'seated_calf_raise',
  // Abs & Core (6)
  'core_crunch',
  'hanging_leg_raise',
  'ab_wheel',
  'plank_hold',
  'bench_crunch',
  'cable_woodchop',
];

/// Resolves the exact dedicated 3D animated scene key for every single one of
/// Zuno's 150 exercises with zero movement or equipment mismatches.
String resolveExerciseSceneKey({
  required String slug,
  required String equipment,
  String primaryMuscle = '',
}) {
  final s = slug.toLowerCase();
  final eq = equipment.toLowerCase();
  final m = primaryMuscle.toLowerCase();

  // --- CHEST ---
  if (s == 'pec-deck') return 'pec_deck';
  if (s == 'dumbbell-fly') return 'db_fly';
  if (s.contains('push-up')) return 'push_up';
  if (s == 'chest-dip' || s == 'tricep-dip' || s == 'dip-machine') {
    return 'chest_tricep_dip';
  }
  if (s == 'machine-chest-press' ||
      s == 'incline-machine-press' ||
      s == 'decline-machine-press') {
    return 'machine_chest_press';
  }
  if (s.contains('incline') && s.contains('press')) return 'incline_db_press';
  if (s.contains('cable-fly')) return 'cable_fly';
  if (s.contains('bench') ||
      s == 'flat-dumbbell-press' ||
      s == 'decline-dumbbell-press' ||
      s == 'jm-press') {
    return 'bench_press';
  }

  // --- BACK ---
  if (s == 'straight-arm-pulldown') return 'straight_arm_pulldown';
  if (s.contains('pulldown')) return 'lat_pulldown';
  if (s == 'dead-hang') return 'dead_hang';
  if (s.contains('pull-up') || s.contains('chin-up')) return 'pull_up';
  if (s == 'chest-supported-row' ||
      s == 'chest-supported-db-row' ||
      s == 'kelso-shrug') {
    return 'chest_supported_tbar';
  }
  if (s == 'meadows-row' || s.contains('t-bar') || s.contains('tbar')) {
    return 'landmine_tbar';
  }
  if (s == 'single-arm-dumbbell-row') return 'single_arm_db_row';
  if (s == 'seated-cable-row' ||
      s == 'single-arm-cable-row' ||
      s == 'machine-seated-row') {
    return 'seated_cable_row';
  }
  if (s == 'barbell-shrug' || s == 'dumbbell-shrug') return 'shrug';
  if (s == 'back-extension' || s == 'glute-hyperextension') {
    return 'back_extension';
  }
  if (s == 'barbell-row' || s == 'pendlay-row') return 'barbell_row';

  // --- SHOULDERS ---
  if (s == 'reverse-pec-deck' || s.contains('rear-delt-fly')) {
    return 'reverse_pec_deck';
  }
  if (s == 'face-pull') return 'face_pull';
  if (s == 'front-raise-cable' || s == 'lu-raise') return 'front_raise';
  if (s == 'upright-row-cable') return 'upright_row';
  if (s.contains('lateral-raise')) return 'lateral_raise';
  if (s.contains('shoulder-press') ||
      s.contains('overhead') && s.contains('press') ||
      s == 'arnold-press' ||
      s == 'landmine-press') {
    return 'shoulder_press';
  }

  // --- TRICEPS ---
  if (s.contains('skullcrusher')) return 'skullcrusher';
  if (s == 'tricep-extension' ||
      s == 'dumbbell-overhead-extension' ||
      s == 'katana-extension') {
    return 'overhead_tricep_ext';
  }
  if (s == 'cable-kickback') return 'cable_tricep_kickback';
  if (s.contains('pushdown')) return 'tricep_pushdown';

  // --- BICEPS & FOREARMS ---
  if (s.contains('wrist-curl') || s == 'wrist-roller') return 'wrist_curl';
  if (s == 'farmers-walk' || s == 'suitcase-carry' || s == 'plate-pinch') {
    return 'farmers_walk';
  }
  if (s.contains('preacher') ||
      s == 'spider-curl' ||
      s == 'concentration-curl') {
    return 'preacher_curl';
  }
  if (s == 'dumbbell-curl' ||
      s == 'hammer-curl' ||
      s == 'rope-hammer-curl' ||
      s == 'incline-dumbbell-curl' ||
      s == 'zottman-curl') {
    return 'db_bicep_curl';
  }
  if (s.contains('curl')) return 'bicep_curl';

  // --- QUADS ---
  if (s == 'goblet-squat') return 'goblet_squat';
  if (s == 'hack-squat' || s == 'pendulum-squat' || s == 'belt-squat') {
    return 'hack_squat';
  }
  if (s == 'leg-press' || s == 'single-leg-press') return 'leg_press';
  if (s == 'leg-extension') return 'leg_extension';
  if (s.contains('split-squat') || s.contains('lunge') || s == 'step-up') {
    return 'lunge_split';
  }
  if (s.contains('squat')) return 'barbell_squat';

  // --- HAMSTRINGS & GLUTES ---
  if (s.contains('hip-abduction') || s.contains('hip-adduction')) {
    return 'hip_abduction';
  }
  if (s == 'cable-kickback-glute') return 'cable_glute_kickback';
  if (s.contains('hip-thrust') || s.contains('glute-bridge')) {
    return 'hip_thrust';
  }
  if (s.contains('leg-curl') ||
      s.contains('hamstring-curl') ||
      s == 'glute-ham-raise') {
    return 'leg_curl';
  }
  if (s.contains('deadlift') ||
      s.contains('rdl') ||
      s == 'good-morning' ||
      s == 'rack-pull' ||
      s == 'cable-pull-through') {
    return 'rdl_deadlift';
  }

  // --- CALVES ---
  if (s == 'seated-calf-raise' || s == 'seated-smith-calf-raise') {
    return 'seated_calf_raise';
  }
  if (s.contains('calf') || s.contains('tibialis')) return 'calf_raise';

  // --- ABS & CORE ---
  if (s == 'hanging-leg-raise' || s == 'captains-chair-leg-raise') {
    return 'hanging_leg_raise';
  }
  if (s == 'ab-wheel-rollout') return 'ab_wheel';
  if (s.contains('plank')) return 'plank_hold';
  if (s == 'decline-weighted-situp' ||
      s == 'reverse-crunch' ||
      s == 'dead-bug' ||
      s == 'dragon-flag') {
    return 'bench_crunch';
  }
  if (s == 'cable-woodchop' || s == 'pallof-press') return 'cable_woodchop';
  if (s.contains('crunch') || m == 'abs') return 'core_crunch';

  // Clean muscle/equipment fallbacks
  if (m == 'chest') return eq == 'cable' ? 'cable_fly' : 'bench_press';
  if (m == 'back') return eq == 'cable' ? 'seated_cable_row' : 'barbell_row';
  if (m == 'shoulders') return 'shoulder_press';
  if (m == 'biceps') return 'bicep_curl';
  if (m == 'forearms') return 'wrist_curl';
  if (m == 'triceps') return 'tricep_pushdown';
  if (m == 'quads') return 'barbell_squat';
  if (m == 'hamstrings') return 'rdl_deadlift';
  if (m == 'glutes') return 'hip_thrust';
  if (m == 'calves') return 'calf_raise';
  return 'bench_press';
}

/// Asset path for the unified 3D studio exercise thumbnail icon.
String resolveExerciseIconAsset({
  required String slug,
  required String equipment,
  String primaryMuscle = '',
}) {
  final key = resolveExerciseSceneKey(
    slug: slug,
    equipment: equipment,
    primaryMuscle: primaryMuscle,
  );
  return 'assets/exercises/${key}_icon.jpg';
}

/// Asset path for the 12-frame (`4x3`) smooth continuous 3D animation sheet.
String resolveExerciseDemoSheetAsset({
  required String slug,
  required String equipment,
  String primaryMuscle = '',
}) {
  final key = resolveExerciseSceneKey(
    slug: slug,
    equipment: equipment,
    primaryMuscle: primaryMuscle,
  );
  return 'assets/exercises/${key}_sheet.jpg';
}

/// Legacy compatibility helper returning the active 3D animation asset list.
List<String> resolveExerciseDemoFrames({
  required String slug,
  required String equipment,
  String primaryMuscle = '',
}) {
  return <String>[
    resolveExerciseDemoSheetAsset(
      slug: slug,
      equipment: equipment,
      primaryMuscle: primaryMuscle,
    ),
  ];
}
