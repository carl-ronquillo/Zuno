/// Maps every one of Zuno's 150 exercises to its realistic 3D studio scene
/// frames (`assets/exercises/<scene>_f0..f4.jpg`) and high-resolution icon.
library;

const List<String> kAllExerciseSceneKeys = <String>[
  'chest_supported_tbar',
  'seated_cable_row',
  'bench_press',
  'incline_db_press',
  'pec_deck',
  'cable_fly',
  'lat_pulldown',
  'landmine_tbar',
  'barbell_row',
  'shoulder_press',
  'lateral_raise',
  'bicep_curl',
  'preacher_curl',
  'tricep_pushdown',
  'barbell_squat',
  'leg_press',
  'leg_extension',
  'leg_curl',
  'rdl_deadlift',
  'hip_thrust',
  'pullup_dip',
  'lunge_split',
  'calf_raise',
  'core_crunch',
];

/// High-resolution bespoke Nano Banana studio renders used directly as primary
/// icons for flagship machines.
const Map<String, String> _nanoBananaIconOverrides = <String, String>{
  'chest_supported_tbar': 'assets/exercises/chest_supported_tbar_icon.jpg',
  'seated_cable_row': 'assets/exercises/seated_cable_row_icon.jpg',
};

/// Resolves the exact 3D studio scene key for any exercise slug / equipment /
/// primary muscle combination.
String resolveExerciseSceneKey({
  required String slug,
  required String equipment,
  String primaryMuscle = '',
}) {
  final s = slug.toLowerCase();
  final eq = equipment.toLowerCase();
  final m = primaryMuscle.toLowerCase();

  // 1. Plate-Loaded Chest-Supported T-Bar Row Machine (ZERO cables!)
  if (s == 'chest-supported-row' ||
      s == 't-bar-row' ||
      s == 'kelso-shrug' ||
      s.contains('chest-supported')) {
    return 'chest_supported_tbar';
  }

  // 2. Floor Landmine / Meadows T-Bar Row
  if (s.contains('meadows') ||
      s.startsWith('t-bar') ||
      s.contains('-t-bar') ||
      s.contains('tbar') ||
      (s.contains('landmine') && s.contains('row'))) {
    return 'landmine_tbar';
  }

  // 3. Seated Cable Row & Face Pulls
  if (s == 'seated-cable-row' ||
      s == 'single-arm-cable-row' ||
      s == 'machine-seated-row' ||
      s == 'face-pull') {
    return 'seated_cable_row';
  }

  // 4. Pec Deck & Reverse Pec Deck
  if (s.contains('pec-deck')) {
    return 'pec_deck';
  }

  // 5. Cable & Dumbbell Flyes
  if (s.contains('fly')) {
    return 'cable_fly';
  }

  // 6. Lat Pulldowns
  if (s.contains('pulldown')) {
    return 'lat_pulldown';
  }

  // 7. Pull-Ups, Chin-Ups, Dips, Dead Hang, Hanging Leg Raise
  if (s.contains('pull-up') ||
      s.contains('chin-up') ||
      s.contains('dip') ||
      s.contains('dead-hang') ||
      s.contains('hanging-leg-raise')) {
    return 'pullup_dip';
  }

  // 8. Incline Presses
  if (s.contains('incline') && s.contains('press')) {
    return 'incline_db_press';
  }

  // 9. Overhead Shoulder Presses & Landmine Press
  if (s.contains('shoulder-press') ||
      s.contains('overhead-barbell-press') ||
      s.contains('overhead-press') ||
      s.contains('arnold-press') ||
      s == 'landmine-press') {
    return 'shoulder_press';
  }

  // 10. Lateral / Front Raises & Upright Rows
  if (s.contains('lateral-raise') ||
      s.contains('front-raise') ||
      s.contains('lu-raise') ||
      s.contains('upright-row')) {
    return 'lateral_raise';
  }

  // 11. Flat / Decline / Close-Grip Bench Press & Push-Ups
  if (s.contains('bench') ||
      s.contains('chest-press') ||
      s.contains('flat-dumbbell-press') ||
      s.contains('decline-dumbbell') ||
      s.contains('decline-machine') ||
      s.contains('jm-press') ||
      s.contains('push-up')) {
    return 'bench_press';
  }

  // 12. Preacher, Spider & Concentration Curls
  if (s.contains('preacher') ||
      s.contains('spider-curl') ||
      s.contains('concentration-curl')) {
    return 'preacher_curl';
  }

  // 13. Tricep Pushdowns, Overhead Extensions, Skullcrushers & Kickbacks
  if (s.contains('pushdown') ||
      s.contains('tricep-extension') ||
      s.contains('skullcrusher') ||
      s.contains('overhead-extension') ||
      s.contains('katana') ||
      s == 'cable-kickback') {
    return 'tricep_pushdown';
  }

  // 14. Leg Press / Hack Squat / Pendulum Squat / Belt Squat Sleds
  if (s.contains('leg-press') && !s.contains('calf')) {
    return 'leg_press';
  }
  if (s.contains('hack-squat') ||
      s.contains('pendulum-squat') ||
      s.contains('belt-squat')) {
    return 'leg_press';
  }

  // 15. Leg Extension Machine
  if (s.contains('leg-extension')) {
    return 'leg_extension';
  }

  // 16. Leg Curls / Nordic / Glute-Ham Raise
  if (s.contains('leg-curl') ||
      s.contains('hamstring-curl') ||
      s.contains('glute-ham-raise')) {
    return 'leg_curl';
  }

  // 17. Calves & Tibialis
  if (s.contains('calf') || s.contains('tibialis')) {
    return 'calf_raise';
  }

  // 18. Bulgarian Split Squat, Lunges & Step-Ups
  if (s.contains('split-squat') ||
      s.contains('lunge') ||
      s.contains('step-up')) {
    return 'lunge_split';
  }

  // 19. Squats (Barbell, Front, Smith, Goblet, Sissy)
  if (s.contains('squat')) {
    return 'barbell_squat';
  }

  // 20. Hip Thrust, Glute Bridge, Hip Abduction/Adduction, Glute Kickback
  if (s.contains('hip-thrust') ||
      s.contains('glute-bridge') ||
      s.contains('hip-abduction') ||
      s.contains('hip-adduction') ||
      s.contains('kickback-glute')) {
    return 'hip_thrust';
  }

  // 21. Deadlifts, RDLs, Good Mornings, Rack Pull, Back Extensions
  if (s.contains('deadlift') ||
      s.contains('rdl') ||
      s.contains('good-morning') ||
      s.contains('rack-pull') ||
      s.contains('back-extension') ||
      s.contains('hyperextension') ||
      s.contains('pull-through')) {
    return 'rdl_deadlift';
  }

  // 22. Bicep & Forearm Curls / Wrist Roller
  if (s.contains('curl') || s.contains('wrist-roller')) {
    return 'bicep_curl';
  }

  // 23. Barbell / Dumbbell Rows, Shrugs & Carries
  if (s.contains('row') ||
      s.contains('shrug') ||
      s.contains('farmers-walk') ||
      s.contains('plate-pinch')) {
    return 'barbell_row';
  }

  // 24. Abs & Core
  if (s.contains('crunch') ||
      s.contains('plank') ||
      s.contains('situp') ||
      s.contains('ab-wheel') ||
      s.contains('leg-raise') ||
      s.contains('pallof') ||
      s.contains('woodchop') ||
      s.contains('dead-bug') ||
      s.contains('dragon-flag') ||
      s.contains('suitcase-carry') ||
      m == 'abs') {
    return 'core_crunch';
  }

  // Clean equipment/muscle fallbacks
  if (m == 'chest') return eq == 'cable' ? 'cable_fly' : 'bench_press';
  if (m == 'back') return eq == 'cable' ? 'seated_cable_row' : 'barbell_row';
  if (m == 'shoulders') return 'shoulder_press';
  if (m == 'biceps' || m == 'forearms') return 'bicep_curl';
  if (m == 'triceps') return 'tricep_pushdown';
  if (m == 'quads') return 'barbell_squat';
  if (m == 'hamstrings') return 'rdl_deadlift';
  if (m == 'glutes') return 'hip_thrust';
  if (m == 'calves') return 'calf_raise';
  return 'bench_press';
}

/// Asset path for the crisp realistic 3D exercise thumbnail icon.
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
  final nano = _nanoBananaIconOverrides[key];
  if (nano != null) return nano;
  // Frame 3 (peak contraction / clearest 3D silhouette) makes the sharpest icon!
  return 'assets/exercises/${key}_f3.jpg';
}

/// All 5 smooth 3D studio animation frames (`f0..f4`) from full stretch to peak
/// squeeze for the realistic 3D exercise demo player.
List<String> resolveExerciseDemoFrames({
  required String slug,
  required String equipment,
  String primaryMuscle = '',
}) {
  final key = resolveExerciseSceneKey(
    slug: slug,
    equipment: equipment,
    primaryMuscle: primaryMuscle,
  );
  return List<String>.generate(
    5,
    (i) => 'assets/exercises/${key}_f$i.jpg',
    growable: false,
  );
}

/// Friendly plain-English equipment label shown on the 3D form player.
String exerciseSceneEquipmentLabel(String sceneKey) {
  return switch (sceneKey) {
    'chest_supported_tbar' => 'Chest-Supported T-Bar',
    'seated_cable_row' => 'Seated Cable Row',
    'bench_press' => 'Flat Bench Press',
    'incline_db_press' => 'Incline Bench',
    'pec_deck' => 'Pec Deck Machine',
    'cable_fly' => 'Cable Crossover',
    'lat_pulldown' => 'Lat Pulldown',
    'landmine_tbar' => 'Landmine T-Bar',
    'barbell_row' => 'Free Weight Row',
    'shoulder_press' => 'Overhead Press',
    'lateral_raise' => 'Lateral Raise',
    'bicep_curl' => 'Arm Curl',
    'preacher_curl' => 'Preacher Bench',
    'tricep_pushdown' => 'Tricep Cable',
    'barbell_squat' => 'Squat Rack',
    'leg_press' => 'Leg Press Sled',
    'leg_extension' => 'Leg Extension',
    'leg_curl' => 'Leg Curl Machine',
    'rdl_deadlift' => 'Hip Hinge',
    'hip_thrust' => 'Hip Thrust Bench',
    'pullup_dip' => 'Bodyweight Bar',
    'lunge_split' => 'Split Squat',
    'calf_raise' => 'Calf Block',
    _ => 'Core Station',
  };
}
