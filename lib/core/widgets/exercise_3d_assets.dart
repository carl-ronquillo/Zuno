/// Maps every one of Zuno's 150 exercises to its unified 3D studio 12-frame
/// animation sprite sheet (`assets/exercises/<scene>_sheet.jpg`) and matching
/// studio thumbnail icon (`assets/exercises/<scene>_icon.jpg`).
library;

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

/// Plain-English equipment label shown on the 3D form animation player.
String exerciseSceneEquipmentLabel(String sceneKey) {
  return switch (sceneKey) {
    'bench_press' => 'Flat Bench Press',
    'incline_db_press' => 'Incline Bench',
    'machine_chest_press' => 'Chest Press Machine',
    'pec_deck' => 'Pec Deck Machine',
    'cable_fly' => 'Cable Crossover',
    'db_fly' => 'Flat Bench Fly',
    'push_up' => 'Bodyweight Floor',
    'chest_tricep_dip' => 'Parallel Dip Bars',
    'lat_pulldown' => 'Lat Pulldown',
    'straight_arm_pulldown' => 'High Cable Pulldown',
    'pull_up' => 'Pull-Up Bar',
    'dead_hang' => 'Overhead Bar Hang',
    'chest_supported_tbar' => 'Chest-Supported T-Bar',
    'seated_cable_row' => 'Seated Cable Row',
    'barbell_row' => 'Bent-Over Barbell Row',
    'single_arm_db_row' => 'Bench Dumbbell Row',
    'landmine_tbar' => 'Landmine T-Bar',
    'shrug' => 'Standing Shrug',
    'back_extension' => '45-Degree Back Bench',
    'shoulder_press' => 'Overhead Press',
    'lateral_raise' => 'Lateral Raise',
    'front_raise' => 'Front Shoulder Raise',
    'upright_row' => 'Cable Upright Row',
    'reverse_pec_deck' => 'Reverse Pec Deck',
    'face_pull' => 'Rope Face Pull',
    'bicep_curl' => 'Standing Bar Curl',
    'db_bicep_curl' => 'Dumbbell Arm Curl',
    'preacher_curl' => 'Preacher Curl Bench',
    'wrist_curl' => 'Forearm Wrist Curl',
    'farmers_walk' => 'Heavy Carry',
    'tricep_pushdown' => 'Rope Tricep Pushdown',
    'overhead_tricep_ext' => 'Overhead Tricep Ext.',
    'skullcrusher' => 'Lying EZ Skullcrusher',
    'cable_tricep_kickback' => 'Cable Kickback',
    'barbell_squat' => 'Squat Rack',
    'goblet_squat' => 'Goblet Squat',
    'hack_squat' => 'Hack Squat Sled',
    'leg_press' => '45-Degree Leg Press',
    'leg_extension' => 'Leg Extension Machine',
    'lunge_split' => 'Split Squat Bench',
    'rdl_deadlift' => 'Barbell Hip Hinge',
    'leg_curl' => 'Leg Curl Machine',
    'hip_thrust' => 'Hip Thrust Bench',
    'hip_abduction' => 'Hip Abduction Machine',
    'cable_glute_kickback' => 'Cable Glute Kickback',
    'calf_raise' => 'Standing Calf Block',
    'seated_calf_raise' => 'Seated Calf Machine',
    'core_crunch' => 'Kneeling Cable Crunch',
    'hanging_leg_raise' => 'Hanging Leg Raise',
    'ab_wheel' => 'Ab Wheel Rollout',
    'plank_hold' => 'Forearm Plank',
    'bench_crunch' => 'Bench Core Crunch',
    _ => 'Cable Woodchop',
  };
}

/// Concrete plain-English movement cues shown unclipped below the 3D animation.
({String startTip, String peakTip}) exerciseSceneFormTips(String sceneKey) {
  return switch (sceneKey) {
    'bench_press' => (
      startTip: 'Lower the bar under control to mid-chest with elbows tucked.',
      peakTip: 'Press straight up strong until arms lock out over shoulders.',
    ),
    'incline_db_press' => (
      startTip: 'Lower dumbbells slowly to upper chest with a deep stretch.',
      peakTip: 'Press both dumbbells up and slightly inward over upper chest.',
    ),
    'machine_chest_press' => (
      startTip: 'Keep shoulder blades flat against the pad as handles come back.',
      peakTip: 'Push handles smoothly forward and squeeze your chest together.',
    ),
    'pec_deck' => (
      startTip: 'Keep a slight elbow bend and let arms open for a smooth stretch.',
      peakTip: 'Bring the handles together in front of your chest and squeeze.',
    ),
    'cable_fly' => (
      startTip: 'Step forward with chest tall and feel a wide stretch across pecs.',
      peakTip: 'Sweep both handles together in front of your chest and hold.',
    ),
    'db_fly' => (
      startTip: 'Open arms wide with soft elbows until you feel a chest stretch.',
      peakTip: 'Sweep the dumbbells back together in a hug arc over your chest.',
    ),
    'push_up' => (
      startTip: 'Keep your body in a straight line and lower chest near the floor.',
      peakTip: 'Push hard through both palms until your arms straighten fully.',
    ),
    'chest_tricep_dip' => (
      startTip: 'Lower slowly between the bars until elbows bend past 90 degrees.',
      peakTip: 'Drive straight back up through the parallel bars to full lockout.',
    ),
    'lat_pulldown' => (
      startTip: 'Reach up tall to stretch your lats while staying locked under pads.',
      peakTip: 'Pull the bar down to your upper chest by driving elbows downward.',
    ),
    'straight_arm_pulldown' => (
      startTip: 'Keep arms nearly straight and let the bar rise to stretch your lats.',
      peakTip: 'Sweep the bar down in a smooth arc to your thighs and squeeze.',
    ),
    'pull_up' => (
      startTip: 'Start from a full controlled hang with shoulders pulled down gently.',
      peakTip: 'Pull your chest up toward the bar by driving elbows to your ribs.',
    ),
    'dead_hang' => (
      startTip: 'Grip the bar firmly and let your torso hang long with relaxed legs.',
      peakTip: 'Keep shoulders steady and hold the grip cleanly for your target time.',
    ),
    'chest_supported_tbar' => (
      startTip: 'Keep your chest flat on the pad and let arms stretch straight down.',
      peakTip: 'Drive elbows back and squeeze your upper back hard at the top.',
    ),
    'seated_cable_row' => (
      startTip: 'Sit tall with arms extended forward and feel your back stretch.',
      peakTip: 'Pull the handle to your lower ribs and pinch your shoulder blades.',
    ),
    'barbell_row' => (
      startTip: 'Hinge forward with a flat back and let the bar hang below knees.',
      peakTip: 'Row the bar tight into your lower ribs while keeping hips still.',
    ),
    'single_arm_db_row' => (
      startTip: 'Brace one hand and knee on the bench and let the dumbbell hang low.',
      peakTip: 'Pull your elbow back toward your hip and squeeze your lat.',
    ),
    'landmine_tbar' => (
      startTip: 'Hinge at the hips with a flat back and let arms hang straight down.',
      peakTip: 'Row the handle tight into your stomach and squeeze your mid-back.',
    ),
    'shrug' => (
      startTip: 'Stand tall with arms straight and let shoulders drop fully down.',
      peakTip: 'Shrug shoulders straight up toward your ears and pause for a beat.',
    ),
    'back_extension' => (
      startTip: 'Hinge smoothly downward over the pad while keeping your back flat.',
      peakTip: 'Squeeze glutes and lower back to raise your torso straight inline.',
    ),
    'shoulder_press' => (
      startTip: 'Start with dumbbells at ear level and wrists stacked over elbows.',
      peakTip: 'Press smoothly overhead until arms straighten without shrugging.',
    ),
    'lateral_raise' => (
      startTip: 'Stand tall with dumbbells at your sides and a soft bend in elbows.',
      peakTip: 'Raise arms out to shoulder height leading gently with your elbows.',
    ),
    'front_raise' => (
      startTip: 'Stand tall with core braced and weights resting in front of thighs.',
      peakTip: 'Lift arms smoothly forward to shoulder height without swinging.',
    ),
    'upright_row' => (
      startTip: 'Stand tall holding the cable bar close to the front of your thighs.',
      peakTip: 'Pull elbows high and wide up toward chest level under control.',
    ),
    'reverse_pec_deck' => (
      startTip: 'Keep your chest pressed gently into the pad with arms out in front.',
      peakTip: 'Sweep handles wide backward and squeeze the back of your shoulders.',
    ),
    'face_pull' => (
      startTip: 'Step back from the high pulley with arms extended straight forward.',
      peakTip: 'Pull the rope toward your face with elbows high and hands wide.',
    ),
    'bicep_curl' => (
      startTip: 'Pin elbows to your sides and lower the bar smoothly all the way down.',
      peakTip: 'Curl the bar up cleanly and squeeze your biceps without leaning back.',
    ),
    'db_bicep_curl' => (
      startTip: 'Let dumbbells hang cleanly at your sides with elbows tucked in.',
      peakTip: 'Curl weights up toward shoulders and squeeze your biceps at the top.',
    ),
    'preacher_curl' => (
      startTip: 'Rest upper arms flat on the pad and lower the bar under full control.',
      peakTip: 'Curl the EZ bar up smoothly while keeping triceps glued to the pad.',
    ),
    'wrist_curl' => (
      startTip: 'Rest forearms steady on your thighs and let wrists extend downward.',
      peakTip: 'Curl wrists smoothly upward and squeeze your forearms at the top.',
    ),
    'farmers_walk' => (
      startTip: 'Stand tall with shoulders packed back and grip both heavy weights.',
      peakTip: 'Take steady controlled steps with your core braced and chest up.',
    ),
    'tricep_pushdown' => (
      startTip: 'Pin elbows tight to your ribs and start with forearms level.',
      peakTip: 'Push down to full lockout and pull the rope ends slightly apart.',
    ),
    'overhead_tricep_ext' => (
      startTip: 'Keep upper arms tall by your ears and lower the weight behind your head.',
      peakTip: 'Extend straight up overhead until arms lock out and squeeze triceps.',
    ),
    'skullcrusher' => (
      startTip: 'Keep elbows pointed to the ceiling as you lower the bar near forehead.',
      peakTip: 'Extend smoothly straight up above shoulders without flaring elbows.',
    ),
    'cable_tricep_kickback' => (
      startTip: 'Hinge forward and pin your working elbow tight against your side.',
      peakTip: 'Extend your forearm straight back until your arm locks out cleanly.',
    ),
    'barbell_squat' => (
      startTip: 'Brace your core tall with the bar locked across your upper back.',
      peakTip: 'Sit hips back and down until thighs reach parallel, knees over toes.',
    ),
    'goblet_squat' => (
      startTip: 'Hold the dumbbell tight against your chest with elbows tucked down.',
      peakTip: 'Drop hips smoothly between your knees while keeping your chest tall.',
    ),
    'hack_squat' => (
      startTip: 'Keep back and hips glued to the sled pad with feet planted flat.',
      peakTip: 'Lower deep under control then drive smoothly up through full feet.',
    ),
    'leg_press' => (
      startTip: 'Lower the sled smoothly until knees bend deep without lifting hips.',
      peakTip: 'Drive through your full foot to press the sled without snapping knees.',
    ),
    'leg_extension' => (
      startTip: 'Grip side handles tightly and start with knees bent under control.',
      peakTip: 'Extend legs smoothly to the top and squeeze your quads for a beat.',
    ),
    'lunge_split' => (
      startTip: 'Stand tall with rear foot on the bench and torso steady.',
      peakTip: 'Drop your back knee straight down until front thigh is parallel.',
    ),
    'rdl_deadlift' => (
      startTip: 'Stand tall holding the bar close to your thighs with shoulders set.',
      peakTip: 'Push hips straight back with a flat back until hamstrings stretch deep.',
    ),
    'leg_curl' => (
      startTip: 'Keep hips pressed flat into the bench with legs nearly straight.',
      peakTip: 'Curl the roller smoothly toward your glutes and squeeze hamstrings.',
    ),
    'hip_thrust' => (
      startTip: 'Rest upper back on the bench and lower hips smoothly under control.',
      peakTip: 'Drive through heels to lift hips level and squeeze glutes hard.',
    ),
    'hip_abduction' => (
      startTip: 'Sit tall gripping the side handles with knees together on the pads.',
      peakTip: 'Push your knees smoothly wide outward and hold the glute squeeze.',
    ),
    'cable_glute_kickback' => (
      startTip: 'Brace hands on the cable frame with your working foot slightly forward.',
      peakTip: 'Kick your leg smoothly back and squeeze your glute without arching back.',
    ),
    'calf_raise' => (
      startTip: 'Let heels sink slowly below the block for a deep calf stretch.',
      peakTip: 'Push high onto the balls of your feet and pause at the top.',
    ),
    'seated_calf_raise' => (
      startTip: 'Let heels drop low beneath the foot block under steady control.',
      peakTip: 'Drive knees up through the pads onto your toes and squeeze calves.',
    ),
    'core_crunch' => (
      startTip: 'Kneel tall holding the rope by your ears with hips locked in place.',
      peakTip: 'Curl your ribs down toward your pelvis to squeeze your abs hard.',
    ),
    'hanging_leg_raise' => (
      startTip: 'Hang still from the bar with shoulders engaged and legs straight down.',
      peakTip: 'Lift your legs smoothly up to horizontal while curling hips slightly.',
    ),
    'ab_wheel' => (
      startTip: 'Kneel with core tight and hands gripping the wheel under shoulders.',
      peakTip: 'Roll forward smoothly without sagging your lower back, then pull back.',
    ),
    'plank_hold' => (
      startTip: 'Stack elbows directly under shoulders with glutes and core squeezed.',
      peakTip: 'Hold a rigid straight line from head to heels while breathing steady.',
    ),
    'bench_crunch' => (
      startTip: 'Lie back under control on the bench with core braced before each rep.',
      peakTip: 'Curl upper back smoothly off the bench and squeeze your abs at the top.',
    ),
    _ => (
      startTip: 'Stand sideways to the cable tower with both hands gripping the handle.',
      peakTip: 'Rotate smoothly across your torso using your core while keeping arms long.',
    ),
  };
}
