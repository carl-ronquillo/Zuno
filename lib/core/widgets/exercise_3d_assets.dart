/// Maps every one of Zuno's 150 exercises to its realistic 3D studio
/// Start/Peak renders (`assets/exercises/<scene>_start.jpg`, `_peak.jpg`)
/// and high-resolution icon (`assets/exercises/<scene>_icon.jpg`).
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
  return 'assets/exercises/${key}_icon.jpg';
}

/// Matched 2-pose (`Start` and `Peak`) 3D studio renders for the clean
/// pose-to-pose form demonstration player.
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
  return <String>[
    'assets/exercises/${key}_start.jpg',
    'assets/exercises/${key}_peak.jpg',
  ];
}

/// Concrete plain-English Start and Peak form cues for every 3D scene.
({String startTip, String peakTip}) exerciseSceneFormTips(String sceneKey) {
  return switch (sceneKey) {
    'chest_supported_tbar' => (
      startTip: 'Keep your chest flat on the pad and reach arms straight down.',
      peakTip: 'Drive elbows back and squeeze your upper back at the top.',
    ),
    'seated_cable_row' => (
      startTip: 'Sit tall with arms extended forward and shoulders stretched.',
      peakTip: 'Pull the handle to your lower ribs and pinch shoulder blades.',
    ),
    'bench_press' => (
      startTip: 'Lower the bar under control to mid-chest with elbows tucked.',
      peakTip: 'Press straight up strong until arms lock out over shoulders.',
    ),
    'incline_db_press' => (
      startTip: 'Lower the dumbbells slowly to upper chest with a deep stretch.',
      peakTip: 'Press both dumbbells up and slightly inward over upper chest.',
    ),
    'pec_deck' => (
      startTip: 'Keep a slight bend in elbows and let arms open for a chest stretch.',
      peakTip: 'Bring the handles together in front of your chest and squeeze.',
    ),
    'cable_fly' => (
      startTip: 'Step forward with chest tall and feel a smooth stretch across pecs.',
      peakTip: 'Sweep the handles together in front of your chest and hold briefly.',
    ),
    'lat_pulldown' => (
      startTip: 'Reach all the way up to stretch your lats while staying seated.',
      peakTip: 'Pull the bar down to your upper chest by driving elbows down.',
    ),
    'landmine_tbar' => (
      startTip: 'Hinge at the hips with a flat back and let arms hang straight.',
      peakTip: 'Row the handle tight into your stomach and squeeze your mid-back.',
    ),
    'barbell_row' => (
      startTip: 'Brace your core with a flat back and let the bar hang at knee height.',
      peakTip: 'Pull the bar toward your lower ribs while keeping hips still.',
    ),
    'shoulder_press' => (
      startTip: 'Start with dumbbells at ear level and wrists stacked over elbows.',
      peakTip: 'Press smoothly overhead until arms straighten without shrugging.',
    ),
    'lateral_raise' => (
      startTip: 'Stand tall with dumbbells at your sides and a soft bend in elbows.',
      peakTip: 'Raise arms out to shoulder height leading gently with your elbows.',
    ),
    'bicep_curl' => (
      startTip: 'Keep elbows tucked at your sides and lower the bar all the way down.',
      peakTip: 'Curl up smoothly and squeeze your biceps without swinging your back.',
    ),
    'preacher_curl' => (
      startTip: 'Rest upper arms flat on the pad and lower under full control.',
      peakTip: 'Curl the EZ bar up smoothly while keeping triceps glued to the pad.',
    ),
    'tricep_pushdown' => (
      startTip: 'Pin elbows tight to your ribs and start with forearms level.',
      peakTip: 'Push down to full lockout and pull the rope ends slightly apart.',
    ),
    'barbell_squat' => (
      startTip: 'Brace your core tall with the bar locked across your upper back.',
      peakTip: 'Sit hips back and down until thighs reach parallel, knees tracking toes.',
    ),
    'leg_press' => (
      startTip: 'Lower the sled smoothly until knees bend cleanly without lifting hips.',
      peakTip: 'Drive through your full foot to press the sled up without locking knees hard.',
    ),
    'leg_extension' => (
      startTip: 'Grip the side handles tightly and start with knees bent under control.',
      peakTip: 'Extend legs smoothly to the top and squeeze your quads for a beat.',
    ),
    'leg_curl' => (
      startTip: 'Keep hips pressed flat into the pad with legs nearly straight.',
      peakTip: 'Curl the roller smoothly toward your glutes and squeeze hamstrings.',
    ),
    'rdl_deadlift' => (
      startTip: 'Stand tall holding the bar close to your thighs with shoulders set.',
      peakTip: 'Push hips straight back with a flat back until hamstrings feel a deep stretch.',
    ),
    'hip_thrust' => (
      startTip: 'Rest upper back on the bench and lower hips smoothly under control.',
      peakTip: 'Drive through your heels to lift hips level and squeeze glutes hard.',
    ),
    'pullup_dip' => (
      startTip: 'Start from a full controlled hang with shoulders pulled down gently.',
      peakTip: 'Pull your chest up toward the bar by driving elbows down to your sides.',
    ),
    'lunge_split' => (
      startTip: 'Stand tall with rear foot resting on the bench and core braced.',
      peakTip: 'Drop your back knee down smoothly until front thigh is parallel.',
    ),
    'calf_raise' => (
      startTip: 'Let heels sink slowly below the block for a deep calf stretch.',
      peakTip: 'Push high onto the balls of your feet and pause at the top.',
    ),
    _ => (
      startTip: 'Kneel tall holding the rope by your ears with hips locked in place.',
      peakTip: 'Curl your ribs down toward your pelvis to squeeze your abs hard.',
    ),
  };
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
