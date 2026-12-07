// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zuno_database.dart';

// ignore_for_file: type=lint
class $UserSettingsTableTable extends UserSettingsTable
    with TableInfo<$UserSettingsTableTable, UserSettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _preferredNameMeta = const VerificationMeta(
    'preferredName',
  );
  @override
  late final GeneratedColumn<String> preferredName = GeneratedColumn<String>(
    'preferred_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _birthYearMeta = const VerificationMeta(
    'birthYear',
  );
  @override
  late final GeneratedColumn<int> birthYear = GeneratedColumn<int>(
    'birth_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _experienceYearsMeta = const VerificationMeta(
    'experienceYears',
  );
  @override
  late final GeneratedColumn<double> experienceYears = GeneratedColumn<double>(
    'experience_years',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
    'goal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trainingDaysPerWeekMeta =
      const VerificationMeta('trainingDaysPerWeek');
  @override
  late final GeneratedColumn<int> trainingDaysPerWeek = GeneratedColumn<int>(
    'training_days_per_week',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trainingWeekdaysJsonMeta =
      const VerificationMeta('trainingWeekdaysJson');
  @override
  late final GeneratedColumn<String> trainingWeekdaysJson =
      GeneratedColumn<String>(
        'training_weekdays_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _sessionLengthMinMeta = const VerificationMeta(
    'sessionLengthMin',
  );
  @override
  late final GeneratedColumn<int> sessionLengthMin = GeneratedColumn<int>(
    'session_length_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _equipmentAccessMeta = const VerificationMeta(
    'equipmentAccess',
  );
  @override
  late final GeneratedColumn<String> equipmentAccess = GeneratedColumn<String>(
    'equipment_access',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _injuriesNotesMeta = const VerificationMeta(
    'injuriesNotes',
  );
  @override
  late final GeneratedColumn<String> injuriesNotes = GeneratedColumn<String>(
    'injuries_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _unitSystemMeta = const VerificationMeta(
    'unitSystem',
  );
  @override
  late final GeneratedColumn<String> unitSystem = GeneratedColumn<String>(
    'unit_system',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kg'),
  );
  static const VerificationMeta _plateWeightKgMeta = const VerificationMeta(
    'plateWeightKg',
  );
  @override
  late final GeneratedColumn<double> plateWeightKg = GeneratedColumn<double>(
    'plate_weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(5.0),
  );
  static const VerificationMeta _defaultRestSecMeta = const VerificationMeta(
    'defaultRestSec',
  );
  @override
  late final GeneratedColumn<int> defaultRestSec = GeneratedColumn<int>(
    'default_rest_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(180),
  );
  static const VerificationMeta _activityLevelMeta = const VerificationMeta(
    'activityLevel',
  );
  @override
  late final GeneratedColumn<String> activityLevel = GeneratedColumn<String>(
    'activity_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dietPreferenceMeta = const VerificationMeta(
    'dietPreference',
  );
  @override
  late final GeneratedColumn<String> dietPreference = GeneratedColumn<String>(
    'diet_preference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _calorieTargetKcalMeta = const VerificationMeta(
    'calorieTargetKcal',
  );
  @override
  late final GeneratedColumn<int> calorieTargetKcal = GeneratedColumn<int>(
    'calorie_target_kcal',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinTargetGMeta = const VerificationMeta(
    'proteinTargetG',
  );
  @override
  late final GeneratedColumn<double> proteinTargetG = GeneratedColumn<double>(
    'protein_target_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatTargetGMeta = const VerificationMeta(
    'fatTargetG',
  );
  @override
  late final GeneratedColumn<double> fatTargetG = GeneratedColumn<double>(
    'fat_target_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsTargetGMeta = const VerificationMeta(
    'carbsTargetG',
  );
  @override
  late final GeneratedColumn<double> carbsTargetG = GeneratedColumn<double>(
    'carbs_target_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weeklyHardSetsTargetMeta =
      const VerificationMeta('weeklyHardSetsTarget');
  @override
  late final GeneratedColumn<int> weeklyHardSetsTarget = GeneratedColumn<int>(
    'weekly_hard_sets_target',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(14),
  );
  static const VerificationMeta _treadmillPromptEnabledMeta =
      const VerificationMeta('treadmillPromptEnabled');
  @override
  late final GeneratedColumn<bool> treadmillPromptEnabled =
      GeneratedColumn<bool>(
        'treadmill_prompt_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("treadmill_prompt_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _timerVibrateMeta = const VerificationMeta(
    'timerVibrate',
  );
  @override
  late final GeneratedColumn<bool> timerVibrate = GeneratedColumn<bool>(
    'timer_vibrate',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("timer_vibrate" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    preferredName,
    birthYear,
    sex,
    heightCm,
    experienceYears,
    goal,
    trainingDaysPerWeek,
    trainingWeekdaysJson,
    sessionLengthMin,
    equipmentAccess,
    injuriesNotes,
    unitSystem,
    plateWeightKg,
    defaultRestSec,
    activityLevel,
    dietPreference,
    calorieTargetKcal,
    proteinTargetG,
    fatTargetG,
    carbsTargetG,
    weeklyHardSetsTarget,
    treadmillPromptEnabled,
    timerVibrate,
    onboardingCompleted,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserSettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('preferred_name')) {
      context.handle(
        _preferredNameMeta,
        preferredName.isAcceptableOrUnknown(
          data['preferred_name']!,
          _preferredNameMeta,
        ),
      );
    }
    if (data.containsKey('birth_year')) {
      context.handle(
        _birthYearMeta,
        birthYear.isAcceptableOrUnknown(data['birth_year']!, _birthYearMeta),
      );
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('experience_years')) {
      context.handle(
        _experienceYearsMeta,
        experienceYears.isAcceptableOrUnknown(
          data['experience_years']!,
          _experienceYearsMeta,
        ),
      );
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
      );
    }
    if (data.containsKey('training_days_per_week')) {
      context.handle(
        _trainingDaysPerWeekMeta,
        trainingDaysPerWeek.isAcceptableOrUnknown(
          data['training_days_per_week']!,
          _trainingDaysPerWeekMeta,
        ),
      );
    }
    if (data.containsKey('training_weekdays_json')) {
      context.handle(
        _trainingWeekdaysJsonMeta,
        trainingWeekdaysJson.isAcceptableOrUnknown(
          data['training_weekdays_json']!,
          _trainingWeekdaysJsonMeta,
        ),
      );
    }
    if (data.containsKey('session_length_min')) {
      context.handle(
        _sessionLengthMinMeta,
        sessionLengthMin.isAcceptableOrUnknown(
          data['session_length_min']!,
          _sessionLengthMinMeta,
        ),
      );
    }
    if (data.containsKey('equipment_access')) {
      context.handle(
        _equipmentAccessMeta,
        equipmentAccess.isAcceptableOrUnknown(
          data['equipment_access']!,
          _equipmentAccessMeta,
        ),
      );
    }
    if (data.containsKey('injuries_notes')) {
      context.handle(
        _injuriesNotesMeta,
        injuriesNotes.isAcceptableOrUnknown(
          data['injuries_notes']!,
          _injuriesNotesMeta,
        ),
      );
    }
    if (data.containsKey('unit_system')) {
      context.handle(
        _unitSystemMeta,
        unitSystem.isAcceptableOrUnknown(data['unit_system']!, _unitSystemMeta),
      );
    }
    if (data.containsKey('plate_weight_kg')) {
      context.handle(
        _plateWeightKgMeta,
        plateWeightKg.isAcceptableOrUnknown(
          data['plate_weight_kg']!,
          _plateWeightKgMeta,
        ),
      );
    }
    if (data.containsKey('default_rest_sec')) {
      context.handle(
        _defaultRestSecMeta,
        defaultRestSec.isAcceptableOrUnknown(
          data['default_rest_sec']!,
          _defaultRestSecMeta,
        ),
      );
    }
    if (data.containsKey('activity_level')) {
      context.handle(
        _activityLevelMeta,
        activityLevel.isAcceptableOrUnknown(
          data['activity_level']!,
          _activityLevelMeta,
        ),
      );
    }
    if (data.containsKey('diet_preference')) {
      context.handle(
        _dietPreferenceMeta,
        dietPreference.isAcceptableOrUnknown(
          data['diet_preference']!,
          _dietPreferenceMeta,
        ),
      );
    }
    if (data.containsKey('calorie_target_kcal')) {
      context.handle(
        _calorieTargetKcalMeta,
        calorieTargetKcal.isAcceptableOrUnknown(
          data['calorie_target_kcal']!,
          _calorieTargetKcalMeta,
        ),
      );
    }
    if (data.containsKey('protein_target_g')) {
      context.handle(
        _proteinTargetGMeta,
        proteinTargetG.isAcceptableOrUnknown(
          data['protein_target_g']!,
          _proteinTargetGMeta,
        ),
      );
    }
    if (data.containsKey('fat_target_g')) {
      context.handle(
        _fatTargetGMeta,
        fatTargetG.isAcceptableOrUnknown(
          data['fat_target_g']!,
          _fatTargetGMeta,
        ),
      );
    }
    if (data.containsKey('carbs_target_g')) {
      context.handle(
        _carbsTargetGMeta,
        carbsTargetG.isAcceptableOrUnknown(
          data['carbs_target_g']!,
          _carbsTargetGMeta,
        ),
      );
    }
    if (data.containsKey('weekly_hard_sets_target')) {
      context.handle(
        _weeklyHardSetsTargetMeta,
        weeklyHardSetsTarget.isAcceptableOrUnknown(
          data['weekly_hard_sets_target']!,
          _weeklyHardSetsTargetMeta,
        ),
      );
    }
    if (data.containsKey('treadmill_prompt_enabled')) {
      context.handle(
        _treadmillPromptEnabledMeta,
        treadmillPromptEnabled.isAcceptableOrUnknown(
          data['treadmill_prompt_enabled']!,
          _treadmillPromptEnabledMeta,
        ),
      );
    }
    if (data.containsKey('timer_vibrate')) {
      context.handle(
        _timerVibrateMeta,
        timerVibrate.isAcceptableOrUnknown(
          data['timer_vibrate']!,
          _timerVibrateMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserSettingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSettingsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      preferredName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_name'],
      ),
      birthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_year'],
      ),
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      ),
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      ),
      experienceYears: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}experience_years'],
      ),
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal'],
      ),
      trainingDaysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}training_days_per_week'],
      ),
      trainingWeekdaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}training_weekdays_json'],
      )!,
      sessionLengthMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_length_min'],
      ),
      equipmentAccess: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment_access'],
      ),
      injuriesNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}injuries_notes'],
      )!,
      unitSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_system'],
      )!,
      plateWeightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}plate_weight_kg'],
      )!,
      defaultRestSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_rest_sec'],
      )!,
      activityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_level'],
      ),
      dietPreference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diet_preference'],
      ),
      calorieTargetKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calorie_target_kcal'],
      ),
      proteinTargetG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_target_g'],
      ),
      fatTargetG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_target_g'],
      ),
      carbsTargetG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_target_g'],
      ),
      weeklyHardSetsTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_hard_sets_target'],
      )!,
      treadmillPromptEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}treadmill_prompt_enabled'],
      )!,
      timerVibrate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}timer_vibrate'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $UserSettingsTableTable createAlias(String alias) {
    return $UserSettingsTableTable(attachedDatabase, alias);
  }
}

class UserSettingsTableData extends DataClass
    implements Insertable<UserSettingsTableData> {
  final String id;
  final String userId;
  final String? preferredName;
  final int? birthYear;
  final String? sex;
  final double? heightCm;
  final double? experienceYears;
  final String? goal;
  final int? trainingDaysPerWeek;
  final String trainingWeekdaysJson;
  final int? sessionLengthMin;
  final String? equipmentAccess;
  final String injuriesNotes;
  final String unitSystem;
  final double plateWeightKg;
  final int defaultRestSec;
  final String? activityLevel;
  final String? dietPreference;
  final int? calorieTargetKcal;
  final double? proteinTargetG;
  final double? fatTargetG;
  final double? carbsTargetG;
  final int weeklyHardSetsTarget;
  final bool treadmillPromptEnabled;
  final bool timerVibrate;
  final bool onboardingCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const UserSettingsTableData({
    required this.id,
    required this.userId,
    this.preferredName,
    this.birthYear,
    this.sex,
    this.heightCm,
    this.experienceYears,
    this.goal,
    this.trainingDaysPerWeek,
    required this.trainingWeekdaysJson,
    this.sessionLengthMin,
    this.equipmentAccess,
    required this.injuriesNotes,
    required this.unitSystem,
    required this.plateWeightKg,
    required this.defaultRestSec,
    this.activityLevel,
    this.dietPreference,
    this.calorieTargetKcal,
    this.proteinTargetG,
    this.fatTargetG,
    this.carbsTargetG,
    required this.weeklyHardSetsTarget,
    required this.treadmillPromptEnabled,
    required this.timerVibrate,
    required this.onboardingCompleted,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || preferredName != null) {
      map['preferred_name'] = Variable<String>(preferredName);
    }
    if (!nullToAbsent || birthYear != null) {
      map['birth_year'] = Variable<int>(birthYear);
    }
    if (!nullToAbsent || sex != null) {
      map['sex'] = Variable<String>(sex);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    if (!nullToAbsent || experienceYears != null) {
      map['experience_years'] = Variable<double>(experienceYears);
    }
    if (!nullToAbsent || goal != null) {
      map['goal'] = Variable<String>(goal);
    }
    if (!nullToAbsent || trainingDaysPerWeek != null) {
      map['training_days_per_week'] = Variable<int>(trainingDaysPerWeek);
    }
    map['training_weekdays_json'] = Variable<String>(trainingWeekdaysJson);
    if (!nullToAbsent || sessionLengthMin != null) {
      map['session_length_min'] = Variable<int>(sessionLengthMin);
    }
    if (!nullToAbsent || equipmentAccess != null) {
      map['equipment_access'] = Variable<String>(equipmentAccess);
    }
    map['injuries_notes'] = Variable<String>(injuriesNotes);
    map['unit_system'] = Variable<String>(unitSystem);
    map['plate_weight_kg'] = Variable<double>(plateWeightKg);
    map['default_rest_sec'] = Variable<int>(defaultRestSec);
    if (!nullToAbsent || activityLevel != null) {
      map['activity_level'] = Variable<String>(activityLevel);
    }
    if (!nullToAbsent || dietPreference != null) {
      map['diet_preference'] = Variable<String>(dietPreference);
    }
    if (!nullToAbsent || calorieTargetKcal != null) {
      map['calorie_target_kcal'] = Variable<int>(calorieTargetKcal);
    }
    if (!nullToAbsent || proteinTargetG != null) {
      map['protein_target_g'] = Variable<double>(proteinTargetG);
    }
    if (!nullToAbsent || fatTargetG != null) {
      map['fat_target_g'] = Variable<double>(fatTargetG);
    }
    if (!nullToAbsent || carbsTargetG != null) {
      map['carbs_target_g'] = Variable<double>(carbsTargetG);
    }
    map['weekly_hard_sets_target'] = Variable<int>(weeklyHardSetsTarget);
    map['treadmill_prompt_enabled'] = Variable<bool>(treadmillPromptEnabled);
    map['timer_vibrate'] = Variable<bool>(timerVibrate);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  UserSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      preferredName: preferredName == null && nullToAbsent
          ? const Value.absent()
          : Value(preferredName),
      birthYear: birthYear == null && nullToAbsent
          ? const Value.absent()
          : Value(birthYear),
      sex: sex == null && nullToAbsent ? const Value.absent() : Value(sex),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      experienceYears: experienceYears == null && nullToAbsent
          ? const Value.absent()
          : Value(experienceYears),
      goal: goal == null && nullToAbsent ? const Value.absent() : Value(goal),
      trainingDaysPerWeek: trainingDaysPerWeek == null && nullToAbsent
          ? const Value.absent()
          : Value(trainingDaysPerWeek),
      trainingWeekdaysJson: Value(trainingWeekdaysJson),
      sessionLengthMin: sessionLengthMin == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionLengthMin),
      equipmentAccess: equipmentAccess == null && nullToAbsent
          ? const Value.absent()
          : Value(equipmentAccess),
      injuriesNotes: Value(injuriesNotes),
      unitSystem: Value(unitSystem),
      plateWeightKg: Value(plateWeightKg),
      defaultRestSec: Value(defaultRestSec),
      activityLevel: activityLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(activityLevel),
      dietPreference: dietPreference == null && nullToAbsent
          ? const Value.absent()
          : Value(dietPreference),
      calorieTargetKcal: calorieTargetKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(calorieTargetKcal),
      proteinTargetG: proteinTargetG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinTargetG),
      fatTargetG: fatTargetG == null && nullToAbsent
          ? const Value.absent()
          : Value(fatTargetG),
      carbsTargetG: carbsTargetG == null && nullToAbsent
          ? const Value.absent()
          : Value(carbsTargetG),
      weeklyHardSetsTarget: Value(weeklyHardSetsTarget),
      treadmillPromptEnabled: Value(treadmillPromptEnabled),
      timerVibrate: Value(timerVibrate),
      onboardingCompleted: Value(onboardingCompleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory UserSettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSettingsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      preferredName: serializer.fromJson<String?>(json['preferredName']),
      birthYear: serializer.fromJson<int?>(json['birthYear']),
      sex: serializer.fromJson<String?>(json['sex']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      experienceYears: serializer.fromJson<double?>(json['experienceYears']),
      goal: serializer.fromJson<String?>(json['goal']),
      trainingDaysPerWeek: serializer.fromJson<int?>(
        json['trainingDaysPerWeek'],
      ),
      trainingWeekdaysJson: serializer.fromJson<String>(
        json['trainingWeekdaysJson'],
      ),
      sessionLengthMin: serializer.fromJson<int?>(json['sessionLengthMin']),
      equipmentAccess: serializer.fromJson<String?>(json['equipmentAccess']),
      injuriesNotes: serializer.fromJson<String>(json['injuriesNotes']),
      unitSystem: serializer.fromJson<String>(json['unitSystem']),
      plateWeightKg: serializer.fromJson<double>(json['plateWeightKg']),
      defaultRestSec: serializer.fromJson<int>(json['defaultRestSec']),
      activityLevel: serializer.fromJson<String?>(json['activityLevel']),
      dietPreference: serializer.fromJson<String?>(json['dietPreference']),
      calorieTargetKcal: serializer.fromJson<int?>(json['calorieTargetKcal']),
      proteinTargetG: serializer.fromJson<double?>(json['proteinTargetG']),
      fatTargetG: serializer.fromJson<double?>(json['fatTargetG']),
      carbsTargetG: serializer.fromJson<double?>(json['carbsTargetG']),
      weeklyHardSetsTarget: serializer.fromJson<int>(
        json['weeklyHardSetsTarget'],
      ),
      treadmillPromptEnabled: serializer.fromJson<bool>(
        json['treadmillPromptEnabled'],
      ),
      timerVibrate: serializer.fromJson<bool>(json['timerVibrate']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'preferredName': serializer.toJson<String?>(preferredName),
      'birthYear': serializer.toJson<int?>(birthYear),
      'sex': serializer.toJson<String?>(sex),
      'heightCm': serializer.toJson<double?>(heightCm),
      'experienceYears': serializer.toJson<double?>(experienceYears),
      'goal': serializer.toJson<String?>(goal),
      'trainingDaysPerWeek': serializer.toJson<int?>(trainingDaysPerWeek),
      'trainingWeekdaysJson': serializer.toJson<String>(trainingWeekdaysJson),
      'sessionLengthMin': serializer.toJson<int?>(sessionLengthMin),
      'equipmentAccess': serializer.toJson<String?>(equipmentAccess),
      'injuriesNotes': serializer.toJson<String>(injuriesNotes),
      'unitSystem': serializer.toJson<String>(unitSystem),
      'plateWeightKg': serializer.toJson<double>(plateWeightKg),
      'defaultRestSec': serializer.toJson<int>(defaultRestSec),
      'activityLevel': serializer.toJson<String?>(activityLevel),
      'dietPreference': serializer.toJson<String?>(dietPreference),
      'calorieTargetKcal': serializer.toJson<int?>(calorieTargetKcal),
      'proteinTargetG': serializer.toJson<double?>(proteinTargetG),
      'fatTargetG': serializer.toJson<double?>(fatTargetG),
      'carbsTargetG': serializer.toJson<double?>(carbsTargetG),
      'weeklyHardSetsTarget': serializer.toJson<int>(weeklyHardSetsTarget),
      'treadmillPromptEnabled': serializer.toJson<bool>(treadmillPromptEnabled),
      'timerVibrate': serializer.toJson<bool>(timerVibrate),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  UserSettingsTableData copyWith({
    String? id,
    String? userId,
    Value<String?> preferredName = const Value.absent(),
    Value<int?> birthYear = const Value.absent(),
    Value<String?> sex = const Value.absent(),
    Value<double?> heightCm = const Value.absent(),
    Value<double?> experienceYears = const Value.absent(),
    Value<String?> goal = const Value.absent(),
    Value<int?> trainingDaysPerWeek = const Value.absent(),
    String? trainingWeekdaysJson,
    Value<int?> sessionLengthMin = const Value.absent(),
    Value<String?> equipmentAccess = const Value.absent(),
    String? injuriesNotes,
    String? unitSystem,
    double? plateWeightKg,
    int? defaultRestSec,
    Value<String?> activityLevel = const Value.absent(),
    Value<String?> dietPreference = const Value.absent(),
    Value<int?> calorieTargetKcal = const Value.absent(),
    Value<double?> proteinTargetG = const Value.absent(),
    Value<double?> fatTargetG = const Value.absent(),
    Value<double?> carbsTargetG = const Value.absent(),
    int? weeklyHardSetsTarget,
    bool? treadmillPromptEnabled,
    bool? timerVibrate,
    bool? onboardingCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => UserSettingsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    preferredName: preferredName.present
        ? preferredName.value
        : this.preferredName,
    birthYear: birthYear.present ? birthYear.value : this.birthYear,
    sex: sex.present ? sex.value : this.sex,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    experienceYears: experienceYears.present
        ? experienceYears.value
        : this.experienceYears,
    goal: goal.present ? goal.value : this.goal,
    trainingDaysPerWeek: trainingDaysPerWeek.present
        ? trainingDaysPerWeek.value
        : this.trainingDaysPerWeek,
    trainingWeekdaysJson: trainingWeekdaysJson ?? this.trainingWeekdaysJson,
    sessionLengthMin: sessionLengthMin.present
        ? sessionLengthMin.value
        : this.sessionLengthMin,
    equipmentAccess: equipmentAccess.present
        ? equipmentAccess.value
        : this.equipmentAccess,
    injuriesNotes: injuriesNotes ?? this.injuriesNotes,
    unitSystem: unitSystem ?? this.unitSystem,
    plateWeightKg: plateWeightKg ?? this.plateWeightKg,
    defaultRestSec: defaultRestSec ?? this.defaultRestSec,
    activityLevel: activityLevel.present
        ? activityLevel.value
        : this.activityLevel,
    dietPreference: dietPreference.present
        ? dietPreference.value
        : this.dietPreference,
    calorieTargetKcal: calorieTargetKcal.present
        ? calorieTargetKcal.value
        : this.calorieTargetKcal,
    proteinTargetG: proteinTargetG.present
        ? proteinTargetG.value
        : this.proteinTargetG,
    fatTargetG: fatTargetG.present ? fatTargetG.value : this.fatTargetG,
    carbsTargetG: carbsTargetG.present ? carbsTargetG.value : this.carbsTargetG,
    weeklyHardSetsTarget: weeklyHardSetsTarget ?? this.weeklyHardSetsTarget,
    treadmillPromptEnabled:
        treadmillPromptEnabled ?? this.treadmillPromptEnabled,
    timerVibrate: timerVibrate ?? this.timerVibrate,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  UserSettingsTableData copyWithCompanion(UserSettingsTableCompanion data) {
    return UserSettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      preferredName: data.preferredName.present
          ? data.preferredName.value
          : this.preferredName,
      birthYear: data.birthYear.present ? data.birthYear.value : this.birthYear,
      sex: data.sex.present ? data.sex.value : this.sex,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      experienceYears: data.experienceYears.present
          ? data.experienceYears.value
          : this.experienceYears,
      goal: data.goal.present ? data.goal.value : this.goal,
      trainingDaysPerWeek: data.trainingDaysPerWeek.present
          ? data.trainingDaysPerWeek.value
          : this.trainingDaysPerWeek,
      trainingWeekdaysJson: data.trainingWeekdaysJson.present
          ? data.trainingWeekdaysJson.value
          : this.trainingWeekdaysJson,
      sessionLengthMin: data.sessionLengthMin.present
          ? data.sessionLengthMin.value
          : this.sessionLengthMin,
      equipmentAccess: data.equipmentAccess.present
          ? data.equipmentAccess.value
          : this.equipmentAccess,
      injuriesNotes: data.injuriesNotes.present
          ? data.injuriesNotes.value
          : this.injuriesNotes,
      unitSystem: data.unitSystem.present
          ? data.unitSystem.value
          : this.unitSystem,
      plateWeightKg: data.plateWeightKg.present
          ? data.plateWeightKg.value
          : this.plateWeightKg,
      defaultRestSec: data.defaultRestSec.present
          ? data.defaultRestSec.value
          : this.defaultRestSec,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      dietPreference: data.dietPreference.present
          ? data.dietPreference.value
          : this.dietPreference,
      calorieTargetKcal: data.calorieTargetKcal.present
          ? data.calorieTargetKcal.value
          : this.calorieTargetKcal,
      proteinTargetG: data.proteinTargetG.present
          ? data.proteinTargetG.value
          : this.proteinTargetG,
      fatTargetG: data.fatTargetG.present
          ? data.fatTargetG.value
          : this.fatTargetG,
      carbsTargetG: data.carbsTargetG.present
          ? data.carbsTargetG.value
          : this.carbsTargetG,
      weeklyHardSetsTarget: data.weeklyHardSetsTarget.present
          ? data.weeklyHardSetsTarget.value
          : this.weeklyHardSetsTarget,
      treadmillPromptEnabled: data.treadmillPromptEnabled.present
          ? data.treadmillPromptEnabled.value
          : this.treadmillPromptEnabled,
      timerVibrate: data.timerVibrate.present
          ? data.timerVibrate.value
          : this.timerVibrate,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('preferredName: $preferredName, ')
          ..write('birthYear: $birthYear, ')
          ..write('sex: $sex, ')
          ..write('heightCm: $heightCm, ')
          ..write('experienceYears: $experienceYears, ')
          ..write('goal: $goal, ')
          ..write('trainingDaysPerWeek: $trainingDaysPerWeek, ')
          ..write('trainingWeekdaysJson: $trainingWeekdaysJson, ')
          ..write('sessionLengthMin: $sessionLengthMin, ')
          ..write('equipmentAccess: $equipmentAccess, ')
          ..write('injuriesNotes: $injuriesNotes, ')
          ..write('unitSystem: $unitSystem, ')
          ..write('plateWeightKg: $plateWeightKg, ')
          ..write('defaultRestSec: $defaultRestSec, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('dietPreference: $dietPreference, ')
          ..write('calorieTargetKcal: $calorieTargetKcal, ')
          ..write('proteinTargetG: $proteinTargetG, ')
          ..write('fatTargetG: $fatTargetG, ')
          ..write('carbsTargetG: $carbsTargetG, ')
          ..write('weeklyHardSetsTarget: $weeklyHardSetsTarget, ')
          ..write('treadmillPromptEnabled: $treadmillPromptEnabled, ')
          ..write('timerVibrate: $timerVibrate, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    userId,
    preferredName,
    birthYear,
    sex,
    heightCm,
    experienceYears,
    goal,
    trainingDaysPerWeek,
    trainingWeekdaysJson,
    sessionLengthMin,
    equipmentAccess,
    injuriesNotes,
    unitSystem,
    plateWeightKg,
    defaultRestSec,
    activityLevel,
    dietPreference,
    calorieTargetKcal,
    proteinTargetG,
    fatTargetG,
    carbsTargetG,
    weeklyHardSetsTarget,
    treadmillPromptEnabled,
    timerVibrate,
    onboardingCompleted,
    createdAt,
    updatedAt,
    deletedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSettingsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.preferredName == this.preferredName &&
          other.birthYear == this.birthYear &&
          other.sex == this.sex &&
          other.heightCm == this.heightCm &&
          other.experienceYears == this.experienceYears &&
          other.goal == this.goal &&
          other.trainingDaysPerWeek == this.trainingDaysPerWeek &&
          other.trainingWeekdaysJson == this.trainingWeekdaysJson &&
          other.sessionLengthMin == this.sessionLengthMin &&
          other.equipmentAccess == this.equipmentAccess &&
          other.injuriesNotes == this.injuriesNotes &&
          other.unitSystem == this.unitSystem &&
          other.plateWeightKg == this.plateWeightKg &&
          other.defaultRestSec == this.defaultRestSec &&
          other.activityLevel == this.activityLevel &&
          other.dietPreference == this.dietPreference &&
          other.calorieTargetKcal == this.calorieTargetKcal &&
          other.proteinTargetG == this.proteinTargetG &&
          other.fatTargetG == this.fatTargetG &&
          other.carbsTargetG == this.carbsTargetG &&
          other.weeklyHardSetsTarget == this.weeklyHardSetsTarget &&
          other.treadmillPromptEnabled == this.treadmillPromptEnabled &&
          other.timerVibrate == this.timerVibrate &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class UserSettingsTableCompanion
    extends UpdateCompanion<UserSettingsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> preferredName;
  final Value<int?> birthYear;
  final Value<String?> sex;
  final Value<double?> heightCm;
  final Value<double?> experienceYears;
  final Value<String?> goal;
  final Value<int?> trainingDaysPerWeek;
  final Value<String> trainingWeekdaysJson;
  final Value<int?> sessionLengthMin;
  final Value<String?> equipmentAccess;
  final Value<String> injuriesNotes;
  final Value<String> unitSystem;
  final Value<double> plateWeightKg;
  final Value<int> defaultRestSec;
  final Value<String?> activityLevel;
  final Value<String?> dietPreference;
  final Value<int?> calorieTargetKcal;
  final Value<double?> proteinTargetG;
  final Value<double?> fatTargetG;
  final Value<double?> carbsTargetG;
  final Value<int> weeklyHardSetsTarget;
  final Value<bool> treadmillPromptEnabled;
  final Value<bool> timerVibrate;
  final Value<bool> onboardingCompleted;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const UserSettingsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.preferredName = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.sex = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.experienceYears = const Value.absent(),
    this.goal = const Value.absent(),
    this.trainingDaysPerWeek = const Value.absent(),
    this.trainingWeekdaysJson = const Value.absent(),
    this.sessionLengthMin = const Value.absent(),
    this.equipmentAccess = const Value.absent(),
    this.injuriesNotes = const Value.absent(),
    this.unitSystem = const Value.absent(),
    this.plateWeightKg = const Value.absent(),
    this.defaultRestSec = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.dietPreference = const Value.absent(),
    this.calorieTargetKcal = const Value.absent(),
    this.proteinTargetG = const Value.absent(),
    this.fatTargetG = const Value.absent(),
    this.carbsTargetG = const Value.absent(),
    this.weeklyHardSetsTarget = const Value.absent(),
    this.treadmillPromptEnabled = const Value.absent(),
    this.timerVibrate = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSettingsTableCompanion.insert({
    required String id,
    required String userId,
    this.preferredName = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.sex = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.experienceYears = const Value.absent(),
    this.goal = const Value.absent(),
    this.trainingDaysPerWeek = const Value.absent(),
    this.trainingWeekdaysJson = const Value.absent(),
    this.sessionLengthMin = const Value.absent(),
    this.equipmentAccess = const Value.absent(),
    this.injuriesNotes = const Value.absent(),
    this.unitSystem = const Value.absent(),
    this.plateWeightKg = const Value.absent(),
    this.defaultRestSec = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.dietPreference = const Value.absent(),
    this.calorieTargetKcal = const Value.absent(),
    this.proteinTargetG = const Value.absent(),
    this.fatTargetG = const Value.absent(),
    this.carbsTargetG = const Value.absent(),
    this.weeklyHardSetsTarget = const Value.absent(),
    this.treadmillPromptEnabled = const Value.absent(),
    this.timerVibrate = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId);
  static Insertable<UserSettingsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? preferredName,
    Expression<int>? birthYear,
    Expression<String>? sex,
    Expression<double>? heightCm,
    Expression<double>? experienceYears,
    Expression<String>? goal,
    Expression<int>? trainingDaysPerWeek,
    Expression<String>? trainingWeekdaysJson,
    Expression<int>? sessionLengthMin,
    Expression<String>? equipmentAccess,
    Expression<String>? injuriesNotes,
    Expression<String>? unitSystem,
    Expression<double>? plateWeightKg,
    Expression<int>? defaultRestSec,
    Expression<String>? activityLevel,
    Expression<String>? dietPreference,
    Expression<int>? calorieTargetKcal,
    Expression<double>? proteinTargetG,
    Expression<double>? fatTargetG,
    Expression<double>? carbsTargetG,
    Expression<int>? weeklyHardSetsTarget,
    Expression<bool>? treadmillPromptEnabled,
    Expression<bool>? timerVibrate,
    Expression<bool>? onboardingCompleted,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (preferredName != null) 'preferred_name': preferredName,
      if (birthYear != null) 'birth_year': birthYear,
      if (sex != null) 'sex': sex,
      if (heightCm != null) 'height_cm': heightCm,
      if (experienceYears != null) 'experience_years': experienceYears,
      if (goal != null) 'goal': goal,
      if (trainingDaysPerWeek != null)
        'training_days_per_week': trainingDaysPerWeek,
      if (trainingWeekdaysJson != null)
        'training_weekdays_json': trainingWeekdaysJson,
      if (sessionLengthMin != null) 'session_length_min': sessionLengthMin,
      if (equipmentAccess != null) 'equipment_access': equipmentAccess,
      if (injuriesNotes != null) 'injuries_notes': injuriesNotes,
      if (unitSystem != null) 'unit_system': unitSystem,
      if (plateWeightKg != null) 'plate_weight_kg': plateWeightKg,
      if (defaultRestSec != null) 'default_rest_sec': defaultRestSec,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (dietPreference != null) 'diet_preference': dietPreference,
      if (calorieTargetKcal != null) 'calorie_target_kcal': calorieTargetKcal,
      if (proteinTargetG != null) 'protein_target_g': proteinTargetG,
      if (fatTargetG != null) 'fat_target_g': fatTargetG,
      if (carbsTargetG != null) 'carbs_target_g': carbsTargetG,
      if (weeklyHardSetsTarget != null)
        'weekly_hard_sets_target': weeklyHardSetsTarget,
      if (treadmillPromptEnabled != null)
        'treadmill_prompt_enabled': treadmillPromptEnabled,
      if (timerVibrate != null) 'timer_vibrate': timerVibrate,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSettingsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? preferredName,
    Value<int?>? birthYear,
    Value<String?>? sex,
    Value<double?>? heightCm,
    Value<double?>? experienceYears,
    Value<String?>? goal,
    Value<int?>? trainingDaysPerWeek,
    Value<String>? trainingWeekdaysJson,
    Value<int?>? sessionLengthMin,
    Value<String?>? equipmentAccess,
    Value<String>? injuriesNotes,
    Value<String>? unitSystem,
    Value<double>? plateWeightKg,
    Value<int>? defaultRestSec,
    Value<String?>? activityLevel,
    Value<String?>? dietPreference,
    Value<int?>? calorieTargetKcal,
    Value<double?>? proteinTargetG,
    Value<double?>? fatTargetG,
    Value<double?>? carbsTargetG,
    Value<int>? weeklyHardSetsTarget,
    Value<bool>? treadmillPromptEnabled,
    Value<bool>? timerVibrate,
    Value<bool>? onboardingCompleted,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return UserSettingsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      preferredName: preferredName ?? this.preferredName,
      birthYear: birthYear ?? this.birthYear,
      sex: sex ?? this.sex,
      heightCm: heightCm ?? this.heightCm,
      experienceYears: experienceYears ?? this.experienceYears,
      goal: goal ?? this.goal,
      trainingDaysPerWeek: trainingDaysPerWeek ?? this.trainingDaysPerWeek,
      trainingWeekdaysJson: trainingWeekdaysJson ?? this.trainingWeekdaysJson,
      sessionLengthMin: sessionLengthMin ?? this.sessionLengthMin,
      equipmentAccess: equipmentAccess ?? this.equipmentAccess,
      injuriesNotes: injuriesNotes ?? this.injuriesNotes,
      unitSystem: unitSystem ?? this.unitSystem,
      plateWeightKg: plateWeightKg ?? this.plateWeightKg,
      defaultRestSec: defaultRestSec ?? this.defaultRestSec,
      activityLevel: activityLevel ?? this.activityLevel,
      dietPreference: dietPreference ?? this.dietPreference,
      calorieTargetKcal: calorieTargetKcal ?? this.calorieTargetKcal,
      proteinTargetG: proteinTargetG ?? this.proteinTargetG,
      fatTargetG: fatTargetG ?? this.fatTargetG,
      carbsTargetG: carbsTargetG ?? this.carbsTargetG,
      weeklyHardSetsTarget: weeklyHardSetsTarget ?? this.weeklyHardSetsTarget,
      treadmillPromptEnabled:
          treadmillPromptEnabled ?? this.treadmillPromptEnabled,
      timerVibrate: timerVibrate ?? this.timerVibrate,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (preferredName.present) {
      map['preferred_name'] = Variable<String>(preferredName.value);
    }
    if (birthYear.present) {
      map['birth_year'] = Variable<int>(birthYear.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (experienceYears.present) {
      map['experience_years'] = Variable<double>(experienceYears.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (trainingDaysPerWeek.present) {
      map['training_days_per_week'] = Variable<int>(trainingDaysPerWeek.value);
    }
    if (trainingWeekdaysJson.present) {
      map['training_weekdays_json'] = Variable<String>(
        trainingWeekdaysJson.value,
      );
    }
    if (sessionLengthMin.present) {
      map['session_length_min'] = Variable<int>(sessionLengthMin.value);
    }
    if (equipmentAccess.present) {
      map['equipment_access'] = Variable<String>(equipmentAccess.value);
    }
    if (injuriesNotes.present) {
      map['injuries_notes'] = Variable<String>(injuriesNotes.value);
    }
    if (unitSystem.present) {
      map['unit_system'] = Variable<String>(unitSystem.value);
    }
    if (plateWeightKg.present) {
      map['plate_weight_kg'] = Variable<double>(plateWeightKg.value);
    }
    if (defaultRestSec.present) {
      map['default_rest_sec'] = Variable<int>(defaultRestSec.value);
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(activityLevel.value);
    }
    if (dietPreference.present) {
      map['diet_preference'] = Variable<String>(dietPreference.value);
    }
    if (calorieTargetKcal.present) {
      map['calorie_target_kcal'] = Variable<int>(calorieTargetKcal.value);
    }
    if (proteinTargetG.present) {
      map['protein_target_g'] = Variable<double>(proteinTargetG.value);
    }
    if (fatTargetG.present) {
      map['fat_target_g'] = Variable<double>(fatTargetG.value);
    }
    if (carbsTargetG.present) {
      map['carbs_target_g'] = Variable<double>(carbsTargetG.value);
    }
    if (weeklyHardSetsTarget.present) {
      map['weekly_hard_sets_target'] = Variable<int>(
        weeklyHardSetsTarget.value,
      );
    }
    if (treadmillPromptEnabled.present) {
      map['treadmill_prompt_enabled'] = Variable<bool>(
        treadmillPromptEnabled.value,
      );
    }
    if (timerVibrate.present) {
      map['timer_vibrate'] = Variable<bool>(timerVibrate.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('preferredName: $preferredName, ')
          ..write('birthYear: $birthYear, ')
          ..write('sex: $sex, ')
          ..write('heightCm: $heightCm, ')
          ..write('experienceYears: $experienceYears, ')
          ..write('goal: $goal, ')
          ..write('trainingDaysPerWeek: $trainingDaysPerWeek, ')
          ..write('trainingWeekdaysJson: $trainingWeekdaysJson, ')
          ..write('sessionLengthMin: $sessionLengthMin, ')
          ..write('equipmentAccess: $equipmentAccess, ')
          ..write('injuriesNotes: $injuriesNotes, ')
          ..write('unitSystem: $unitSystem, ')
          ..write('plateWeightKg: $plateWeightKg, ')
          ..write('defaultRestSec: $defaultRestSec, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('dietPreference: $dietPreference, ')
          ..write('calorieTargetKcal: $calorieTargetKcal, ')
          ..write('proteinTargetG: $proteinTargetG, ')
          ..write('fatTargetG: $fatTargetG, ')
          ..write('carbsTargetG: $carbsTargetG, ')
          ..write('weeklyHardSetsTarget: $weeklyHardSetsTarget, ')
          ..write('treadmillPromptEnabled: $treadmillPromptEnabled, ')
          ..write('timerVibrate: $timerVibrate, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BodyMetricsTableTable extends BodyMetricsTable
    with TableInfo<$BodyMetricsTableTable, BodyMetricsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BodyMetricsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedOnMeta = const VerificationMeta(
    'recordedOn',
  );
  @override
  late final GeneratedColumn<String> recordedOn = GeneratedColumn<String>(
    'recorded_on',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _neckCmMeta = const VerificationMeta('neckCm');
  @override
  late final GeneratedColumn<double> neckCm = GeneratedColumn<double>(
    'neck_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waistCmMeta = const VerificationMeta(
    'waistCm',
  );
  @override
  late final GeneratedColumn<double> waistCm = GeneratedColumn<double>(
    'waist_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hipCmMeta = const VerificationMeta('hipCm');
  @override
  late final GeneratedColumn<double> hipCm = GeneratedColumn<double>(
    'hip_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chestCmMeta = const VerificationMeta(
    'chestCm',
  );
  @override
  late final GeneratedColumn<double> chestCm = GeneratedColumn<double>(
    'chest_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _armCmMeta = const VerificationMeta('armCm');
  @override
  late final GeneratedColumn<double> armCm = GeneratedColumn<double>(
    'arm_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _thighCmMeta = const VerificationMeta(
    'thighCm',
  );
  @override
  late final GeneratedColumn<double> thighCm = GeneratedColumn<double>(
    'thigh_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manualBodyFatPctMeta = const VerificationMeta(
    'manualBodyFatPct',
  );
  @override
  late final GeneratedColumn<double> manualBodyFatPct = GeneratedColumn<double>(
    'manual_body_fat_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _navyBodyFatPctMeta = const VerificationMeta(
    'navyBodyFatPct',
  );
  @override
  late final GeneratedColumn<double> navyBodyFatPct = GeneratedColumn<double>(
    'navy_body_fat_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    recordedOn,
    weightKg,
    neckCm,
    waistCm,
    hipCm,
    chestCm,
    armCm,
    thighCm,
    manualBodyFatPct,
    navyBodyFatPct,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'body_metrics_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<BodyMetricsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('recorded_on')) {
      context.handle(
        _recordedOnMeta,
        recordedOn.isAcceptableOrUnknown(data['recorded_on']!, _recordedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedOnMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('neck_cm')) {
      context.handle(
        _neckCmMeta,
        neckCm.isAcceptableOrUnknown(data['neck_cm']!, _neckCmMeta),
      );
    }
    if (data.containsKey('waist_cm')) {
      context.handle(
        _waistCmMeta,
        waistCm.isAcceptableOrUnknown(data['waist_cm']!, _waistCmMeta),
      );
    }
    if (data.containsKey('hip_cm')) {
      context.handle(
        _hipCmMeta,
        hipCm.isAcceptableOrUnknown(data['hip_cm']!, _hipCmMeta),
      );
    }
    if (data.containsKey('chest_cm')) {
      context.handle(
        _chestCmMeta,
        chestCm.isAcceptableOrUnknown(data['chest_cm']!, _chestCmMeta),
      );
    }
    if (data.containsKey('arm_cm')) {
      context.handle(
        _armCmMeta,
        armCm.isAcceptableOrUnknown(data['arm_cm']!, _armCmMeta),
      );
    }
    if (data.containsKey('thigh_cm')) {
      context.handle(
        _thighCmMeta,
        thighCm.isAcceptableOrUnknown(data['thigh_cm']!, _thighCmMeta),
      );
    }
    if (data.containsKey('manual_body_fat_pct')) {
      context.handle(
        _manualBodyFatPctMeta,
        manualBodyFatPct.isAcceptableOrUnknown(
          data['manual_body_fat_pct']!,
          _manualBodyFatPctMeta,
        ),
      );
    }
    if (data.containsKey('navy_body_fat_pct')) {
      context.handle(
        _navyBodyFatPctMeta,
        navyBodyFatPct.isAcceptableOrUnknown(
          data['navy_body_fat_pct']!,
          _navyBodyFatPctMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BodyMetricsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BodyMetricsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      recordedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recorded_on'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      neckCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}neck_cm'],
      ),
      waistCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}waist_cm'],
      ),
      hipCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hip_cm'],
      ),
      chestCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}chest_cm'],
      ),
      armCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}arm_cm'],
      ),
      thighCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}thigh_cm'],
      ),
      manualBodyFatPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}manual_body_fat_pct'],
      ),
      navyBodyFatPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}navy_body_fat_pct'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $BodyMetricsTableTable createAlias(String alias) {
    return $BodyMetricsTableTable(attachedDatabase, alias);
  }
}

class BodyMetricsTableData extends DataClass
    implements Insertable<BodyMetricsTableData> {
  final String id;
  final String userId;
  final String recordedOn;
  final double? weightKg;
  final double? neckCm;
  final double? waistCm;
  final double? hipCm;
  final double? chestCm;
  final double? armCm;
  final double? thighCm;
  final double? manualBodyFatPct;
  final double? navyBodyFatPct;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const BodyMetricsTableData({
    required this.id,
    required this.userId,
    required this.recordedOn,
    this.weightKg,
    this.neckCm,
    this.waistCm,
    this.hipCm,
    this.chestCm,
    this.armCm,
    this.thighCm,
    this.manualBodyFatPct,
    this.navyBodyFatPct,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['recorded_on'] = Variable<String>(recordedOn);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || neckCm != null) {
      map['neck_cm'] = Variable<double>(neckCm);
    }
    if (!nullToAbsent || waistCm != null) {
      map['waist_cm'] = Variable<double>(waistCm);
    }
    if (!nullToAbsent || hipCm != null) {
      map['hip_cm'] = Variable<double>(hipCm);
    }
    if (!nullToAbsent || chestCm != null) {
      map['chest_cm'] = Variable<double>(chestCm);
    }
    if (!nullToAbsent || armCm != null) {
      map['arm_cm'] = Variable<double>(armCm);
    }
    if (!nullToAbsent || thighCm != null) {
      map['thigh_cm'] = Variable<double>(thighCm);
    }
    if (!nullToAbsent || manualBodyFatPct != null) {
      map['manual_body_fat_pct'] = Variable<double>(manualBodyFatPct);
    }
    if (!nullToAbsent || navyBodyFatPct != null) {
      map['navy_body_fat_pct'] = Variable<double>(navyBodyFatPct);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  BodyMetricsTableCompanion toCompanion(bool nullToAbsent) {
    return BodyMetricsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      recordedOn: Value(recordedOn),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      neckCm: neckCm == null && nullToAbsent
          ? const Value.absent()
          : Value(neckCm),
      waistCm: waistCm == null && nullToAbsent
          ? const Value.absent()
          : Value(waistCm),
      hipCm: hipCm == null && nullToAbsent
          ? const Value.absent()
          : Value(hipCm),
      chestCm: chestCm == null && nullToAbsent
          ? const Value.absent()
          : Value(chestCm),
      armCm: armCm == null && nullToAbsent
          ? const Value.absent()
          : Value(armCm),
      thighCm: thighCm == null && nullToAbsent
          ? const Value.absent()
          : Value(thighCm),
      manualBodyFatPct: manualBodyFatPct == null && nullToAbsent
          ? const Value.absent()
          : Value(manualBodyFatPct),
      navyBodyFatPct: navyBodyFatPct == null && nullToAbsent
          ? const Value.absent()
          : Value(navyBodyFatPct),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory BodyMetricsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BodyMetricsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      recordedOn: serializer.fromJson<String>(json['recordedOn']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      neckCm: serializer.fromJson<double?>(json['neckCm']),
      waistCm: serializer.fromJson<double?>(json['waistCm']),
      hipCm: serializer.fromJson<double?>(json['hipCm']),
      chestCm: serializer.fromJson<double?>(json['chestCm']),
      armCm: serializer.fromJson<double?>(json['armCm']),
      thighCm: serializer.fromJson<double?>(json['thighCm']),
      manualBodyFatPct: serializer.fromJson<double?>(json['manualBodyFatPct']),
      navyBodyFatPct: serializer.fromJson<double?>(json['navyBodyFatPct']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'recordedOn': serializer.toJson<String>(recordedOn),
      'weightKg': serializer.toJson<double?>(weightKg),
      'neckCm': serializer.toJson<double?>(neckCm),
      'waistCm': serializer.toJson<double?>(waistCm),
      'hipCm': serializer.toJson<double?>(hipCm),
      'chestCm': serializer.toJson<double?>(chestCm),
      'armCm': serializer.toJson<double?>(armCm),
      'thighCm': serializer.toJson<double?>(thighCm),
      'manualBodyFatPct': serializer.toJson<double?>(manualBodyFatPct),
      'navyBodyFatPct': serializer.toJson<double?>(navyBodyFatPct),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  BodyMetricsTableData copyWith({
    String? id,
    String? userId,
    String? recordedOn,
    Value<double?> weightKg = const Value.absent(),
    Value<double?> neckCm = const Value.absent(),
    Value<double?> waistCm = const Value.absent(),
    Value<double?> hipCm = const Value.absent(),
    Value<double?> chestCm = const Value.absent(),
    Value<double?> armCm = const Value.absent(),
    Value<double?> thighCm = const Value.absent(),
    Value<double?> manualBodyFatPct = const Value.absent(),
    Value<double?> navyBodyFatPct = const Value.absent(),
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => BodyMetricsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    recordedOn: recordedOn ?? this.recordedOn,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    neckCm: neckCm.present ? neckCm.value : this.neckCm,
    waistCm: waistCm.present ? waistCm.value : this.waistCm,
    hipCm: hipCm.present ? hipCm.value : this.hipCm,
    chestCm: chestCm.present ? chestCm.value : this.chestCm,
    armCm: armCm.present ? armCm.value : this.armCm,
    thighCm: thighCm.present ? thighCm.value : this.thighCm,
    manualBodyFatPct: manualBodyFatPct.present
        ? manualBodyFatPct.value
        : this.manualBodyFatPct,
    navyBodyFatPct: navyBodyFatPct.present
        ? navyBodyFatPct.value
        : this.navyBodyFatPct,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  BodyMetricsTableData copyWithCompanion(BodyMetricsTableCompanion data) {
    return BodyMetricsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      recordedOn: data.recordedOn.present
          ? data.recordedOn.value
          : this.recordedOn,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      neckCm: data.neckCm.present ? data.neckCm.value : this.neckCm,
      waistCm: data.waistCm.present ? data.waistCm.value : this.waistCm,
      hipCm: data.hipCm.present ? data.hipCm.value : this.hipCm,
      chestCm: data.chestCm.present ? data.chestCm.value : this.chestCm,
      armCm: data.armCm.present ? data.armCm.value : this.armCm,
      thighCm: data.thighCm.present ? data.thighCm.value : this.thighCm,
      manualBodyFatPct: data.manualBodyFatPct.present
          ? data.manualBodyFatPct.value
          : this.manualBodyFatPct,
      navyBodyFatPct: data.navyBodyFatPct.present
          ? data.navyBodyFatPct.value
          : this.navyBodyFatPct,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BodyMetricsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('recordedOn: $recordedOn, ')
          ..write('weightKg: $weightKg, ')
          ..write('neckCm: $neckCm, ')
          ..write('waistCm: $waistCm, ')
          ..write('hipCm: $hipCm, ')
          ..write('chestCm: $chestCm, ')
          ..write('armCm: $armCm, ')
          ..write('thighCm: $thighCm, ')
          ..write('manualBodyFatPct: $manualBodyFatPct, ')
          ..write('navyBodyFatPct: $navyBodyFatPct, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    recordedOn,
    weightKg,
    neckCm,
    waistCm,
    hipCm,
    chestCm,
    armCm,
    thighCm,
    manualBodyFatPct,
    navyBodyFatPct,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BodyMetricsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.recordedOn == this.recordedOn &&
          other.weightKg == this.weightKg &&
          other.neckCm == this.neckCm &&
          other.waistCm == this.waistCm &&
          other.hipCm == this.hipCm &&
          other.chestCm == this.chestCm &&
          other.armCm == this.armCm &&
          other.thighCm == this.thighCm &&
          other.manualBodyFatPct == this.manualBodyFatPct &&
          other.navyBodyFatPct == this.navyBodyFatPct &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class BodyMetricsTableCompanion extends UpdateCompanion<BodyMetricsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> recordedOn;
  final Value<double?> weightKg;
  final Value<double?> neckCm;
  final Value<double?> waistCm;
  final Value<double?> hipCm;
  final Value<double?> chestCm;
  final Value<double?> armCm;
  final Value<double?> thighCm;
  final Value<double?> manualBodyFatPct;
  final Value<double?> navyBodyFatPct;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const BodyMetricsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.recordedOn = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.neckCm = const Value.absent(),
    this.waistCm = const Value.absent(),
    this.hipCm = const Value.absent(),
    this.chestCm = const Value.absent(),
    this.armCm = const Value.absent(),
    this.thighCm = const Value.absent(),
    this.manualBodyFatPct = const Value.absent(),
    this.navyBodyFatPct = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BodyMetricsTableCompanion.insert({
    required String id,
    required String userId,
    required String recordedOn,
    this.weightKg = const Value.absent(),
    this.neckCm = const Value.absent(),
    this.waistCm = const Value.absent(),
    this.hipCm = const Value.absent(),
    this.chestCm = const Value.absent(),
    this.armCm = const Value.absent(),
    this.thighCm = const Value.absent(),
    this.manualBodyFatPct = const Value.absent(),
    this.navyBodyFatPct = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       recordedOn = Value(recordedOn);
  static Insertable<BodyMetricsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? recordedOn,
    Expression<double>? weightKg,
    Expression<double>? neckCm,
    Expression<double>? waistCm,
    Expression<double>? hipCm,
    Expression<double>? chestCm,
    Expression<double>? armCm,
    Expression<double>? thighCm,
    Expression<double>? manualBodyFatPct,
    Expression<double>? navyBodyFatPct,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (recordedOn != null) 'recorded_on': recordedOn,
      if (weightKg != null) 'weight_kg': weightKg,
      if (neckCm != null) 'neck_cm': neckCm,
      if (waistCm != null) 'waist_cm': waistCm,
      if (hipCm != null) 'hip_cm': hipCm,
      if (chestCm != null) 'chest_cm': chestCm,
      if (armCm != null) 'arm_cm': armCm,
      if (thighCm != null) 'thigh_cm': thighCm,
      if (manualBodyFatPct != null) 'manual_body_fat_pct': manualBodyFatPct,
      if (navyBodyFatPct != null) 'navy_body_fat_pct': navyBodyFatPct,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BodyMetricsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? recordedOn,
    Value<double?>? weightKg,
    Value<double?>? neckCm,
    Value<double?>? waistCm,
    Value<double?>? hipCm,
    Value<double?>? chestCm,
    Value<double?>? armCm,
    Value<double?>? thighCm,
    Value<double?>? manualBodyFatPct,
    Value<double?>? navyBodyFatPct,
    Value<String>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return BodyMetricsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      recordedOn: recordedOn ?? this.recordedOn,
      weightKg: weightKg ?? this.weightKg,
      neckCm: neckCm ?? this.neckCm,
      waistCm: waistCm ?? this.waistCm,
      hipCm: hipCm ?? this.hipCm,
      chestCm: chestCm ?? this.chestCm,
      armCm: armCm ?? this.armCm,
      thighCm: thighCm ?? this.thighCm,
      manualBodyFatPct: manualBodyFatPct ?? this.manualBodyFatPct,
      navyBodyFatPct: navyBodyFatPct ?? this.navyBodyFatPct,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (recordedOn.present) {
      map['recorded_on'] = Variable<String>(recordedOn.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (neckCm.present) {
      map['neck_cm'] = Variable<double>(neckCm.value);
    }
    if (waistCm.present) {
      map['waist_cm'] = Variable<double>(waistCm.value);
    }
    if (hipCm.present) {
      map['hip_cm'] = Variable<double>(hipCm.value);
    }
    if (chestCm.present) {
      map['chest_cm'] = Variable<double>(chestCm.value);
    }
    if (armCm.present) {
      map['arm_cm'] = Variable<double>(armCm.value);
    }
    if (thighCm.present) {
      map['thigh_cm'] = Variable<double>(thighCm.value);
    }
    if (manualBodyFatPct.present) {
      map['manual_body_fat_pct'] = Variable<double>(manualBodyFatPct.value);
    }
    if (navyBodyFatPct.present) {
      map['navy_body_fat_pct'] = Variable<double>(navyBodyFatPct.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BodyMetricsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('recordedOn: $recordedOn, ')
          ..write('weightKg: $weightKg, ')
          ..write('neckCm: $neckCm, ')
          ..write('waistCm: $waistCm, ')
          ..write('hipCm: $hipCm, ')
          ..write('chestCm: $chestCm, ')
          ..write('armCm: $armCm, ')
          ..write('thighCm: $thighCm, ')
          ..write('manualBodyFatPct: $manualBodyFatPct, ')
          ..write('navyBodyFatPct: $navyBodyFatPct, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeeklyCheckinsTableTable extends WeeklyCheckinsTable
    with TableInfo<$WeeklyCheckinsTableTable, WeeklyCheckinsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeeklyCheckinsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weekStartMeta = const VerificationMeta(
    'weekStart',
  );
  @override
  late final GeneratedColumn<String> weekStart = GeneratedColumn<String>(
    'week_start',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waistCmMeta = const VerificationMeta(
    'waistCm',
  );
  @override
  late final GeneratedColumn<double> waistCm = GeneratedColumn<double>(
    'waist_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _measurementsJsonMeta = const VerificationMeta(
    'measurementsJson',
  );
  @override
  late final GeneratedColumn<String> measurementsJson = GeneratedColumn<String>(
    'measurements_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _sleepScoreMeta = const VerificationMeta(
    'sleepScore',
  );
  @override
  late final GeneratedColumn<int> sleepScore = GeneratedColumn<int>(
    'sleep_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _energyScoreMeta = const VerificationMeta(
    'energyScore',
  );
  @override
  late final GeneratedColumn<int> energyScore = GeneratedColumn<int>(
    'energy_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sorenessScoreMeta = const VerificationMeta(
    'sorenessScore',
  );
  @override
  late final GeneratedColumn<int> sorenessScore = GeneratedColumn<int>(
    'soreness_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stressScoreMeta = const VerificationMeta(
    'stressScore',
  );
  @override
  late final GeneratedColumn<int> stressScore = GeneratedColumn<int>(
    'stress_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _adherencePctMeta = const VerificationMeta(
    'adherencePct',
  );
  @override
  late final GeneratedColumn<int> adherencePct = GeneratedColumn<int>(
    'adherence_pct',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avgCaloriesKcalMeta = const VerificationMeta(
    'avgCaloriesKcal',
  );
  @override
  late final GeneratedColumn<int> avgCaloriesKcal = GeneratedColumn<int>(
    'avg_calories_kcal',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ruleTipsJsonMeta = const VerificationMeta(
    'ruleTipsJson',
  );
  @override
  late final GeneratedColumn<String> ruleTipsJson = GeneratedColumn<String>(
    'rule_tips_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _coachSummaryMeta = const VerificationMeta(
    'coachSummary',
  );
  @override
  late final GeneratedColumn<String> coachSummary = GeneratedColumn<String>(
    'coach_summary',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    weekStart,
    weightKg,
    waistCm,
    measurementsJson,
    sleepScore,
    energyScore,
    sorenessScore,
    stressScore,
    adherencePct,
    avgCaloriesKcal,
    ruleTipsJson,
    coachSummary,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weekly_checkins_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeeklyCheckinsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('week_start')) {
      context.handle(
        _weekStartMeta,
        weekStart.isAcceptableOrUnknown(data['week_start']!, _weekStartMeta),
      );
    } else if (isInserting) {
      context.missing(_weekStartMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('waist_cm')) {
      context.handle(
        _waistCmMeta,
        waistCm.isAcceptableOrUnknown(data['waist_cm']!, _waistCmMeta),
      );
    }
    if (data.containsKey('measurements_json')) {
      context.handle(
        _measurementsJsonMeta,
        measurementsJson.isAcceptableOrUnknown(
          data['measurements_json']!,
          _measurementsJsonMeta,
        ),
      );
    }
    if (data.containsKey('sleep_score')) {
      context.handle(
        _sleepScoreMeta,
        sleepScore.isAcceptableOrUnknown(data['sleep_score']!, _sleepScoreMeta),
      );
    }
    if (data.containsKey('energy_score')) {
      context.handle(
        _energyScoreMeta,
        energyScore.isAcceptableOrUnknown(
          data['energy_score']!,
          _energyScoreMeta,
        ),
      );
    }
    if (data.containsKey('soreness_score')) {
      context.handle(
        _sorenessScoreMeta,
        sorenessScore.isAcceptableOrUnknown(
          data['soreness_score']!,
          _sorenessScoreMeta,
        ),
      );
    }
    if (data.containsKey('stress_score')) {
      context.handle(
        _stressScoreMeta,
        stressScore.isAcceptableOrUnknown(
          data['stress_score']!,
          _stressScoreMeta,
        ),
      );
    }
    if (data.containsKey('adherence_pct')) {
      context.handle(
        _adherencePctMeta,
        adherencePct.isAcceptableOrUnknown(
          data['adherence_pct']!,
          _adherencePctMeta,
        ),
      );
    }
    if (data.containsKey('avg_calories_kcal')) {
      context.handle(
        _avgCaloriesKcalMeta,
        avgCaloriesKcal.isAcceptableOrUnknown(
          data['avg_calories_kcal']!,
          _avgCaloriesKcalMeta,
        ),
      );
    }
    if (data.containsKey('rule_tips_json')) {
      context.handle(
        _ruleTipsJsonMeta,
        ruleTipsJson.isAcceptableOrUnknown(
          data['rule_tips_json']!,
          _ruleTipsJsonMeta,
        ),
      );
    }
    if (data.containsKey('coach_summary')) {
      context.handle(
        _coachSummaryMeta,
        coachSummary.isAcceptableOrUnknown(
          data['coach_summary']!,
          _coachSummaryMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeeklyCheckinsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeeklyCheckinsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      weekStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}week_start'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      waistCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}waist_cm'],
      ),
      measurementsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurements_json'],
      )!,
      sleepScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_score'],
      ),
      energyScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}energy_score'],
      ),
      sorenessScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}soreness_score'],
      ),
      stressScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stress_score'],
      ),
      adherencePct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}adherence_pct'],
      ),
      avgCaloriesKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avg_calories_kcal'],
      ),
      ruleTipsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_tips_json'],
      )!,
      coachSummary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coach_summary'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $WeeklyCheckinsTableTable createAlias(String alias) {
    return $WeeklyCheckinsTableTable(attachedDatabase, alias);
  }
}

class WeeklyCheckinsTableData extends DataClass
    implements Insertable<WeeklyCheckinsTableData> {
  final String id;
  final String userId;
  final String weekStart;
  final double? weightKg;
  final double? waistCm;
  final String measurementsJson;
  final int? sleepScore;
  final int? energyScore;
  final int? sorenessScore;
  final int? stressScore;
  final int? adherencePct;
  final int? avgCaloriesKcal;
  final String ruleTipsJson;
  final String? coachSummary;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const WeeklyCheckinsTableData({
    required this.id,
    required this.userId,
    required this.weekStart,
    this.weightKg,
    this.waistCm,
    required this.measurementsJson,
    this.sleepScore,
    this.energyScore,
    this.sorenessScore,
    this.stressScore,
    this.adherencePct,
    this.avgCaloriesKcal,
    required this.ruleTipsJson,
    this.coachSummary,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['week_start'] = Variable<String>(weekStart);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || waistCm != null) {
      map['waist_cm'] = Variable<double>(waistCm);
    }
    map['measurements_json'] = Variable<String>(measurementsJson);
    if (!nullToAbsent || sleepScore != null) {
      map['sleep_score'] = Variable<int>(sleepScore);
    }
    if (!nullToAbsent || energyScore != null) {
      map['energy_score'] = Variable<int>(energyScore);
    }
    if (!nullToAbsent || sorenessScore != null) {
      map['soreness_score'] = Variable<int>(sorenessScore);
    }
    if (!nullToAbsent || stressScore != null) {
      map['stress_score'] = Variable<int>(stressScore);
    }
    if (!nullToAbsent || adherencePct != null) {
      map['adherence_pct'] = Variable<int>(adherencePct);
    }
    if (!nullToAbsent || avgCaloriesKcal != null) {
      map['avg_calories_kcal'] = Variable<int>(avgCaloriesKcal);
    }
    map['rule_tips_json'] = Variable<String>(ruleTipsJson);
    if (!nullToAbsent || coachSummary != null) {
      map['coach_summary'] = Variable<String>(coachSummary);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  WeeklyCheckinsTableCompanion toCompanion(bool nullToAbsent) {
    return WeeklyCheckinsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      weekStart: Value(weekStart),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      waistCm: waistCm == null && nullToAbsent
          ? const Value.absent()
          : Value(waistCm),
      measurementsJson: Value(measurementsJson),
      sleepScore: sleepScore == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepScore),
      energyScore: energyScore == null && nullToAbsent
          ? const Value.absent()
          : Value(energyScore),
      sorenessScore: sorenessScore == null && nullToAbsent
          ? const Value.absent()
          : Value(sorenessScore),
      stressScore: stressScore == null && nullToAbsent
          ? const Value.absent()
          : Value(stressScore),
      adherencePct: adherencePct == null && nullToAbsent
          ? const Value.absent()
          : Value(adherencePct),
      avgCaloriesKcal: avgCaloriesKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(avgCaloriesKcal),
      ruleTipsJson: Value(ruleTipsJson),
      coachSummary: coachSummary == null && nullToAbsent
          ? const Value.absent()
          : Value(coachSummary),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory WeeklyCheckinsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeeklyCheckinsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      weekStart: serializer.fromJson<String>(json['weekStart']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      waistCm: serializer.fromJson<double?>(json['waistCm']),
      measurementsJson: serializer.fromJson<String>(json['measurementsJson']),
      sleepScore: serializer.fromJson<int?>(json['sleepScore']),
      energyScore: serializer.fromJson<int?>(json['energyScore']),
      sorenessScore: serializer.fromJson<int?>(json['sorenessScore']),
      stressScore: serializer.fromJson<int?>(json['stressScore']),
      adherencePct: serializer.fromJson<int?>(json['adherencePct']),
      avgCaloriesKcal: serializer.fromJson<int?>(json['avgCaloriesKcal']),
      ruleTipsJson: serializer.fromJson<String>(json['ruleTipsJson']),
      coachSummary: serializer.fromJson<String?>(json['coachSummary']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'weekStart': serializer.toJson<String>(weekStart),
      'weightKg': serializer.toJson<double?>(weightKg),
      'waistCm': serializer.toJson<double?>(waistCm),
      'measurementsJson': serializer.toJson<String>(measurementsJson),
      'sleepScore': serializer.toJson<int?>(sleepScore),
      'energyScore': serializer.toJson<int?>(energyScore),
      'sorenessScore': serializer.toJson<int?>(sorenessScore),
      'stressScore': serializer.toJson<int?>(stressScore),
      'adherencePct': serializer.toJson<int?>(adherencePct),
      'avgCaloriesKcal': serializer.toJson<int?>(avgCaloriesKcal),
      'ruleTipsJson': serializer.toJson<String>(ruleTipsJson),
      'coachSummary': serializer.toJson<String?>(coachSummary),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  WeeklyCheckinsTableData copyWith({
    String? id,
    String? userId,
    String? weekStart,
    Value<double?> weightKg = const Value.absent(),
    Value<double?> waistCm = const Value.absent(),
    String? measurementsJson,
    Value<int?> sleepScore = const Value.absent(),
    Value<int?> energyScore = const Value.absent(),
    Value<int?> sorenessScore = const Value.absent(),
    Value<int?> stressScore = const Value.absent(),
    Value<int?> adherencePct = const Value.absent(),
    Value<int?> avgCaloriesKcal = const Value.absent(),
    String? ruleTipsJson,
    Value<String?> coachSummary = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => WeeklyCheckinsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    weekStart: weekStart ?? this.weekStart,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    waistCm: waistCm.present ? waistCm.value : this.waistCm,
    measurementsJson: measurementsJson ?? this.measurementsJson,
    sleepScore: sleepScore.present ? sleepScore.value : this.sleepScore,
    energyScore: energyScore.present ? energyScore.value : this.energyScore,
    sorenessScore: sorenessScore.present
        ? sorenessScore.value
        : this.sorenessScore,
    stressScore: stressScore.present ? stressScore.value : this.stressScore,
    adherencePct: adherencePct.present ? adherencePct.value : this.adherencePct,
    avgCaloriesKcal: avgCaloriesKcal.present
        ? avgCaloriesKcal.value
        : this.avgCaloriesKcal,
    ruleTipsJson: ruleTipsJson ?? this.ruleTipsJson,
    coachSummary: coachSummary.present ? coachSummary.value : this.coachSummary,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  WeeklyCheckinsTableData copyWithCompanion(WeeklyCheckinsTableCompanion data) {
    return WeeklyCheckinsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      weekStart: data.weekStart.present ? data.weekStart.value : this.weekStart,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      waistCm: data.waistCm.present ? data.waistCm.value : this.waistCm,
      measurementsJson: data.measurementsJson.present
          ? data.measurementsJson.value
          : this.measurementsJson,
      sleepScore: data.sleepScore.present
          ? data.sleepScore.value
          : this.sleepScore,
      energyScore: data.energyScore.present
          ? data.energyScore.value
          : this.energyScore,
      sorenessScore: data.sorenessScore.present
          ? data.sorenessScore.value
          : this.sorenessScore,
      stressScore: data.stressScore.present
          ? data.stressScore.value
          : this.stressScore,
      adherencePct: data.adherencePct.present
          ? data.adherencePct.value
          : this.adherencePct,
      avgCaloriesKcal: data.avgCaloriesKcal.present
          ? data.avgCaloriesKcal.value
          : this.avgCaloriesKcal,
      ruleTipsJson: data.ruleTipsJson.present
          ? data.ruleTipsJson.value
          : this.ruleTipsJson,
      coachSummary: data.coachSummary.present
          ? data.coachSummary.value
          : this.coachSummary,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeeklyCheckinsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('weekStart: $weekStart, ')
          ..write('weightKg: $weightKg, ')
          ..write('waistCm: $waistCm, ')
          ..write('measurementsJson: $measurementsJson, ')
          ..write('sleepScore: $sleepScore, ')
          ..write('energyScore: $energyScore, ')
          ..write('sorenessScore: $sorenessScore, ')
          ..write('stressScore: $stressScore, ')
          ..write('adherencePct: $adherencePct, ')
          ..write('avgCaloriesKcal: $avgCaloriesKcal, ')
          ..write('ruleTipsJson: $ruleTipsJson, ')
          ..write('coachSummary: $coachSummary, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    weekStart,
    weightKg,
    waistCm,
    measurementsJson,
    sleepScore,
    energyScore,
    sorenessScore,
    stressScore,
    adherencePct,
    avgCaloriesKcal,
    ruleTipsJson,
    coachSummary,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeeklyCheckinsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.weekStart == this.weekStart &&
          other.weightKg == this.weightKg &&
          other.waistCm == this.waistCm &&
          other.measurementsJson == this.measurementsJson &&
          other.sleepScore == this.sleepScore &&
          other.energyScore == this.energyScore &&
          other.sorenessScore == this.sorenessScore &&
          other.stressScore == this.stressScore &&
          other.adherencePct == this.adherencePct &&
          other.avgCaloriesKcal == this.avgCaloriesKcal &&
          other.ruleTipsJson == this.ruleTipsJson &&
          other.coachSummary == this.coachSummary &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class WeeklyCheckinsTableCompanion
    extends UpdateCompanion<WeeklyCheckinsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> weekStart;
  final Value<double?> weightKg;
  final Value<double?> waistCm;
  final Value<String> measurementsJson;
  final Value<int?> sleepScore;
  final Value<int?> energyScore;
  final Value<int?> sorenessScore;
  final Value<int?> stressScore;
  final Value<int?> adherencePct;
  final Value<int?> avgCaloriesKcal;
  final Value<String> ruleTipsJson;
  final Value<String?> coachSummary;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const WeeklyCheckinsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.weekStart = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.waistCm = const Value.absent(),
    this.measurementsJson = const Value.absent(),
    this.sleepScore = const Value.absent(),
    this.energyScore = const Value.absent(),
    this.sorenessScore = const Value.absent(),
    this.stressScore = const Value.absent(),
    this.adherencePct = const Value.absent(),
    this.avgCaloriesKcal = const Value.absent(),
    this.ruleTipsJson = const Value.absent(),
    this.coachSummary = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeeklyCheckinsTableCompanion.insert({
    required String id,
    required String userId,
    required String weekStart,
    this.weightKg = const Value.absent(),
    this.waistCm = const Value.absent(),
    this.measurementsJson = const Value.absent(),
    this.sleepScore = const Value.absent(),
    this.energyScore = const Value.absent(),
    this.sorenessScore = const Value.absent(),
    this.stressScore = const Value.absent(),
    this.adherencePct = const Value.absent(),
    this.avgCaloriesKcal = const Value.absent(),
    this.ruleTipsJson = const Value.absent(),
    this.coachSummary = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       weekStart = Value(weekStart);
  static Insertable<WeeklyCheckinsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? weekStart,
    Expression<double>? weightKg,
    Expression<double>? waistCm,
    Expression<String>? measurementsJson,
    Expression<int>? sleepScore,
    Expression<int>? energyScore,
    Expression<int>? sorenessScore,
    Expression<int>? stressScore,
    Expression<int>? adherencePct,
    Expression<int>? avgCaloriesKcal,
    Expression<String>? ruleTipsJson,
    Expression<String>? coachSummary,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (weekStart != null) 'week_start': weekStart,
      if (weightKg != null) 'weight_kg': weightKg,
      if (waistCm != null) 'waist_cm': waistCm,
      if (measurementsJson != null) 'measurements_json': measurementsJson,
      if (sleepScore != null) 'sleep_score': sleepScore,
      if (energyScore != null) 'energy_score': energyScore,
      if (sorenessScore != null) 'soreness_score': sorenessScore,
      if (stressScore != null) 'stress_score': stressScore,
      if (adherencePct != null) 'adherence_pct': adherencePct,
      if (avgCaloriesKcal != null) 'avg_calories_kcal': avgCaloriesKcal,
      if (ruleTipsJson != null) 'rule_tips_json': ruleTipsJson,
      if (coachSummary != null) 'coach_summary': coachSummary,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeeklyCheckinsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? weekStart,
    Value<double?>? weightKg,
    Value<double?>? waistCm,
    Value<String>? measurementsJson,
    Value<int?>? sleepScore,
    Value<int?>? energyScore,
    Value<int?>? sorenessScore,
    Value<int?>? stressScore,
    Value<int?>? adherencePct,
    Value<int?>? avgCaloriesKcal,
    Value<String>? ruleTipsJson,
    Value<String?>? coachSummary,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return WeeklyCheckinsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      weekStart: weekStart ?? this.weekStart,
      weightKg: weightKg ?? this.weightKg,
      waistCm: waistCm ?? this.waistCm,
      measurementsJson: measurementsJson ?? this.measurementsJson,
      sleepScore: sleepScore ?? this.sleepScore,
      energyScore: energyScore ?? this.energyScore,
      sorenessScore: sorenessScore ?? this.sorenessScore,
      stressScore: stressScore ?? this.stressScore,
      adherencePct: adherencePct ?? this.adherencePct,
      avgCaloriesKcal: avgCaloriesKcal ?? this.avgCaloriesKcal,
      ruleTipsJson: ruleTipsJson ?? this.ruleTipsJson,
      coachSummary: coachSummary ?? this.coachSummary,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (weekStart.present) {
      map['week_start'] = Variable<String>(weekStart.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (waistCm.present) {
      map['waist_cm'] = Variable<double>(waistCm.value);
    }
    if (measurementsJson.present) {
      map['measurements_json'] = Variable<String>(measurementsJson.value);
    }
    if (sleepScore.present) {
      map['sleep_score'] = Variable<int>(sleepScore.value);
    }
    if (energyScore.present) {
      map['energy_score'] = Variable<int>(energyScore.value);
    }
    if (sorenessScore.present) {
      map['soreness_score'] = Variable<int>(sorenessScore.value);
    }
    if (stressScore.present) {
      map['stress_score'] = Variable<int>(stressScore.value);
    }
    if (adherencePct.present) {
      map['adherence_pct'] = Variable<int>(adherencePct.value);
    }
    if (avgCaloriesKcal.present) {
      map['avg_calories_kcal'] = Variable<int>(avgCaloriesKcal.value);
    }
    if (ruleTipsJson.present) {
      map['rule_tips_json'] = Variable<String>(ruleTipsJson.value);
    }
    if (coachSummary.present) {
      map['coach_summary'] = Variable<String>(coachSummary.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeeklyCheckinsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('weekStart: $weekStart, ')
          ..write('weightKg: $weightKg, ')
          ..write('waistCm: $waistCm, ')
          ..write('measurementsJson: $measurementsJson, ')
          ..write('sleepScore: $sleepScore, ')
          ..write('energyScore: $energyScore, ')
          ..write('sorenessScore: $sorenessScore, ')
          ..write('stressScore: $stressScore, ')
          ..write('adherencePct: $adherencePct, ')
          ..write('avgCaloriesKcal: $avgCaloriesKcal, ')
          ..write('ruleTipsJson: $ruleTipsJson, ')
          ..write('coachSummary: $coachSummary, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExercisesTableTable extends ExercisesTable
    with TableInfo<$ExercisesTableTable, ExercisesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _primaryMuscleMeta = const VerificationMeta(
    'primaryMuscle',
  );
  @override
  late final GeneratedColumn<String> primaryMuscle = GeneratedColumn<String>(
    'primary_muscle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondaryMusclesJsonMeta =
      const VerificationMeta('secondaryMusclesJson');
  @override
  late final GeneratedColumn<String> secondaryMusclesJson =
      GeneratedColumn<String>(
        'secondary_muscles_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _equipmentMeta = const VerificationMeta(
    'equipment',
  );
  @override
  late final GeneratedColumn<String> equipment = GeneratedColumn<String>(
    'equipment',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movementTypeMeta = const VerificationMeta(
    'movementType',
  );
  @override
  late final GeneratedColumn<String> movementType = GeneratedColumn<String>(
    'movement_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultRepMinMeta = const VerificationMeta(
    'defaultRepMin',
  );
  @override
  late final GeneratedColumn<int> defaultRepMin = GeneratedColumn<int>(
    'default_rep_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _defaultRepMaxMeta = const VerificationMeta(
    'defaultRepMax',
  );
  @override
  late final GeneratedColumn<int> defaultRepMax = GeneratedColumn<int>(
    'default_rep_max',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(12),
  );
  static const VerificationMeta _loadIncrementKgMeta = const VerificationMeta(
    'loadIncrementKg',
  );
  @override
  late final GeneratedColumn<double> loadIncrementKg = GeneratedColumn<double>(
    'load_increment_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2.5),
  );
  static const VerificationMeta _cuesJsonMeta = const VerificationMeta(
    'cuesJson',
  );
  @override
  late final GeneratedColumn<String> cuesJson = GeneratedColumn<String>(
    'cues_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _commonMistakesJsonMeta =
      const VerificationMeta('commonMistakesJson');
  @override
  late final GeneratedColumn<String> commonMistakesJson =
      GeneratedColumn<String>(
        'common_mistakes_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _isMostKnownMeta = const VerificationMeta(
    'isMostKnown',
  );
  @override
  late final GeneratedColumn<bool> isMostKnown = GeneratedColumn<bool>(
    'is_most_known',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_most_known" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isBestPickMeta = const VerificationMeta(
    'isBestPick',
  );
  @override
  late final GeneratedColumn<bool> isBestPick = GeneratedColumn<bool>(
    'is_best_pick',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_best_pick" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _evidenceNoteMeta = const VerificationMeta(
    'evidenceNote',
  );
  @override
  late final GeneratedColumn<String> evidenceNote = GeneratedColumn<String>(
    'evidence_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _traditionalNoteMeta = const VerificationMeta(
    'traditionalNote',
  );
  @override
  late final GeneratedColumn<String> traditionalNote = GeneratedColumn<String>(
    'traditional_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _swapSlugsJsonMeta = const VerificationMeta(
    'swapSlugsJson',
  );
  @override
  late final GeneratedColumn<String> swapSlugsJson = GeneratedColumn<String>(
    'swap_slugs_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _animationAssetKeyMeta = const VerificationMeta(
    'animationAssetKey',
  );
  @override
  late final GeneratedColumn<String> animationAssetKey =
      GeneratedColumn<String>(
        'animation_asset_key',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    name,
    primaryMuscle,
    secondaryMusclesJson,
    equipment,
    movementType,
    defaultRepMin,
    defaultRepMax,
    loadIncrementKg,
    cuesJson,
    commonMistakesJson,
    isMostKnown,
    isBestPick,
    evidenceNote,
    traditionalNote,
    swapSlugsJson,
    animationAssetKey,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExercisesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('primary_muscle')) {
      context.handle(
        _primaryMuscleMeta,
        primaryMuscle.isAcceptableOrUnknown(
          data['primary_muscle']!,
          _primaryMuscleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_primaryMuscleMeta);
    }
    if (data.containsKey('secondary_muscles_json')) {
      context.handle(
        _secondaryMusclesJsonMeta,
        secondaryMusclesJson.isAcceptableOrUnknown(
          data['secondary_muscles_json']!,
          _secondaryMusclesJsonMeta,
        ),
      );
    }
    if (data.containsKey('equipment')) {
      context.handle(
        _equipmentMeta,
        equipment.isAcceptableOrUnknown(data['equipment']!, _equipmentMeta),
      );
    } else if (isInserting) {
      context.missing(_equipmentMeta);
    }
    if (data.containsKey('movement_type')) {
      context.handle(
        _movementTypeMeta,
        movementType.isAcceptableOrUnknown(
          data['movement_type']!,
          _movementTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movementTypeMeta);
    }
    if (data.containsKey('default_rep_min')) {
      context.handle(
        _defaultRepMinMeta,
        defaultRepMin.isAcceptableOrUnknown(
          data['default_rep_min']!,
          _defaultRepMinMeta,
        ),
      );
    }
    if (data.containsKey('default_rep_max')) {
      context.handle(
        _defaultRepMaxMeta,
        defaultRepMax.isAcceptableOrUnknown(
          data['default_rep_max']!,
          _defaultRepMaxMeta,
        ),
      );
    }
    if (data.containsKey('load_increment_kg')) {
      context.handle(
        _loadIncrementKgMeta,
        loadIncrementKg.isAcceptableOrUnknown(
          data['load_increment_kg']!,
          _loadIncrementKgMeta,
        ),
      );
    }
    if (data.containsKey('cues_json')) {
      context.handle(
        _cuesJsonMeta,
        cuesJson.isAcceptableOrUnknown(data['cues_json']!, _cuesJsonMeta),
      );
    }
    if (data.containsKey('common_mistakes_json')) {
      context.handle(
        _commonMistakesJsonMeta,
        commonMistakesJson.isAcceptableOrUnknown(
          data['common_mistakes_json']!,
          _commonMistakesJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_most_known')) {
      context.handle(
        _isMostKnownMeta,
        isMostKnown.isAcceptableOrUnknown(
          data['is_most_known']!,
          _isMostKnownMeta,
        ),
      );
    }
    if (data.containsKey('is_best_pick')) {
      context.handle(
        _isBestPickMeta,
        isBestPick.isAcceptableOrUnknown(
          data['is_best_pick']!,
          _isBestPickMeta,
        ),
      );
    }
    if (data.containsKey('evidence_note')) {
      context.handle(
        _evidenceNoteMeta,
        evidenceNote.isAcceptableOrUnknown(
          data['evidence_note']!,
          _evidenceNoteMeta,
        ),
      );
    }
    if (data.containsKey('traditional_note')) {
      context.handle(
        _traditionalNoteMeta,
        traditionalNote.isAcceptableOrUnknown(
          data['traditional_note']!,
          _traditionalNoteMeta,
        ),
      );
    }
    if (data.containsKey('swap_slugs_json')) {
      context.handle(
        _swapSlugsJsonMeta,
        swapSlugsJson.isAcceptableOrUnknown(
          data['swap_slugs_json']!,
          _swapSlugsJsonMeta,
        ),
      );
    }
    if (data.containsKey('animation_asset_key')) {
      context.handle(
        _animationAssetKeyMeta,
        animationAssetKey.isAcceptableOrUnknown(
          data['animation_asset_key']!,
          _animationAssetKeyMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExercisesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExercisesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      primaryMuscle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_muscle'],
      )!,
      secondaryMusclesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secondary_muscles_json'],
      )!,
      equipment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment'],
      )!,
      movementType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movement_type'],
      )!,
      defaultRepMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_rep_min'],
      )!,
      defaultRepMax: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_rep_max'],
      )!,
      loadIncrementKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}load_increment_kg'],
      )!,
      cuesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cues_json'],
      )!,
      commonMistakesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}common_mistakes_json'],
      )!,
      isMostKnown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_most_known'],
      )!,
      isBestPick: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_best_pick'],
      )!,
      evidenceNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evidence_note'],
      )!,
      traditionalNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}traditional_note'],
      )!,
      swapSlugsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}swap_slugs_json'],
      )!,
      animationAssetKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animation_asset_key'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ExercisesTableTable createAlias(String alias) {
    return $ExercisesTableTable(attachedDatabase, alias);
  }
}

class ExercisesTableData extends DataClass
    implements Insertable<ExercisesTableData> {
  final String id;
  final String slug;
  final String name;
  final String primaryMuscle;
  final String secondaryMusclesJson;
  final String equipment;
  final String movementType;
  final int defaultRepMin;
  final int defaultRepMax;
  final double loadIncrementKg;
  final String cuesJson;
  final String commonMistakesJson;
  final bool isMostKnown;
  final bool isBestPick;
  final String evidenceNote;
  final String traditionalNote;
  final String swapSlugsJson;
  final String? animationAssetKey;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const ExercisesTableData({
    required this.id,
    required this.slug,
    required this.name,
    required this.primaryMuscle,
    required this.secondaryMusclesJson,
    required this.equipment,
    required this.movementType,
    required this.defaultRepMin,
    required this.defaultRepMax,
    required this.loadIncrementKg,
    required this.cuesJson,
    required this.commonMistakesJson,
    required this.isMostKnown,
    required this.isBestPick,
    required this.evidenceNote,
    required this.traditionalNote,
    required this.swapSlugsJson,
    this.animationAssetKey,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['primary_muscle'] = Variable<String>(primaryMuscle);
    map['secondary_muscles_json'] = Variable<String>(secondaryMusclesJson);
    map['equipment'] = Variable<String>(equipment);
    map['movement_type'] = Variable<String>(movementType);
    map['default_rep_min'] = Variable<int>(defaultRepMin);
    map['default_rep_max'] = Variable<int>(defaultRepMax);
    map['load_increment_kg'] = Variable<double>(loadIncrementKg);
    map['cues_json'] = Variable<String>(cuesJson);
    map['common_mistakes_json'] = Variable<String>(commonMistakesJson);
    map['is_most_known'] = Variable<bool>(isMostKnown);
    map['is_best_pick'] = Variable<bool>(isBestPick);
    map['evidence_note'] = Variable<String>(evidenceNote);
    map['traditional_note'] = Variable<String>(traditionalNote);
    map['swap_slugs_json'] = Variable<String>(swapSlugsJson);
    if (!nullToAbsent || animationAssetKey != null) {
      map['animation_asset_key'] = Variable<String>(animationAssetKey);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ExercisesTableCompanion toCompanion(bool nullToAbsent) {
    return ExercisesTableCompanion(
      id: Value(id),
      slug: Value(slug),
      name: Value(name),
      primaryMuscle: Value(primaryMuscle),
      secondaryMusclesJson: Value(secondaryMusclesJson),
      equipment: Value(equipment),
      movementType: Value(movementType),
      defaultRepMin: Value(defaultRepMin),
      defaultRepMax: Value(defaultRepMax),
      loadIncrementKg: Value(loadIncrementKg),
      cuesJson: Value(cuesJson),
      commonMistakesJson: Value(commonMistakesJson),
      isMostKnown: Value(isMostKnown),
      isBestPick: Value(isBestPick),
      evidenceNote: Value(evidenceNote),
      traditionalNote: Value(traditionalNote),
      swapSlugsJson: Value(swapSlugsJson),
      animationAssetKey: animationAssetKey == null && nullToAbsent
          ? const Value.absent()
          : Value(animationAssetKey),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ExercisesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExercisesTableData(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      primaryMuscle: serializer.fromJson<String>(json['primaryMuscle']),
      secondaryMusclesJson: serializer.fromJson<String>(
        json['secondaryMusclesJson'],
      ),
      equipment: serializer.fromJson<String>(json['equipment']),
      movementType: serializer.fromJson<String>(json['movementType']),
      defaultRepMin: serializer.fromJson<int>(json['defaultRepMin']),
      defaultRepMax: serializer.fromJson<int>(json['defaultRepMax']),
      loadIncrementKg: serializer.fromJson<double>(json['loadIncrementKg']),
      cuesJson: serializer.fromJson<String>(json['cuesJson']),
      commonMistakesJson: serializer.fromJson<String>(
        json['commonMistakesJson'],
      ),
      isMostKnown: serializer.fromJson<bool>(json['isMostKnown']),
      isBestPick: serializer.fromJson<bool>(json['isBestPick']),
      evidenceNote: serializer.fromJson<String>(json['evidenceNote']),
      traditionalNote: serializer.fromJson<String>(json['traditionalNote']),
      swapSlugsJson: serializer.fromJson<String>(json['swapSlugsJson']),
      animationAssetKey: serializer.fromJson<String?>(
        json['animationAssetKey'],
      ),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'primaryMuscle': serializer.toJson<String>(primaryMuscle),
      'secondaryMusclesJson': serializer.toJson<String>(secondaryMusclesJson),
      'equipment': serializer.toJson<String>(equipment),
      'movementType': serializer.toJson<String>(movementType),
      'defaultRepMin': serializer.toJson<int>(defaultRepMin),
      'defaultRepMax': serializer.toJson<int>(defaultRepMax),
      'loadIncrementKg': serializer.toJson<double>(loadIncrementKg),
      'cuesJson': serializer.toJson<String>(cuesJson),
      'commonMistakesJson': serializer.toJson<String>(commonMistakesJson),
      'isMostKnown': serializer.toJson<bool>(isMostKnown),
      'isBestPick': serializer.toJson<bool>(isBestPick),
      'evidenceNote': serializer.toJson<String>(evidenceNote),
      'traditionalNote': serializer.toJson<String>(traditionalNote),
      'swapSlugsJson': serializer.toJson<String>(swapSlugsJson),
      'animationAssetKey': serializer.toJson<String?>(animationAssetKey),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ExercisesTableData copyWith({
    String? id,
    String? slug,
    String? name,
    String? primaryMuscle,
    String? secondaryMusclesJson,
    String? equipment,
    String? movementType,
    int? defaultRepMin,
    int? defaultRepMax,
    double? loadIncrementKg,
    String? cuesJson,
    String? commonMistakesJson,
    bool? isMostKnown,
    bool? isBestPick,
    String? evidenceNote,
    String? traditionalNote,
    String? swapSlugsJson,
    Value<String?> animationAssetKey = const Value.absent(),
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ExercisesTableData(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    name: name ?? this.name,
    primaryMuscle: primaryMuscle ?? this.primaryMuscle,
    secondaryMusclesJson: secondaryMusclesJson ?? this.secondaryMusclesJson,
    equipment: equipment ?? this.equipment,
    movementType: movementType ?? this.movementType,
    defaultRepMin: defaultRepMin ?? this.defaultRepMin,
    defaultRepMax: defaultRepMax ?? this.defaultRepMax,
    loadIncrementKg: loadIncrementKg ?? this.loadIncrementKg,
    cuesJson: cuesJson ?? this.cuesJson,
    commonMistakesJson: commonMistakesJson ?? this.commonMistakesJson,
    isMostKnown: isMostKnown ?? this.isMostKnown,
    isBestPick: isBestPick ?? this.isBestPick,
    evidenceNote: evidenceNote ?? this.evidenceNote,
    traditionalNote: traditionalNote ?? this.traditionalNote,
    swapSlugsJson: swapSlugsJson ?? this.swapSlugsJson,
    animationAssetKey: animationAssetKey.present
        ? animationAssetKey.value
        : this.animationAssetKey,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ExercisesTableData copyWithCompanion(ExercisesTableCompanion data) {
    return ExercisesTableData(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      primaryMuscle: data.primaryMuscle.present
          ? data.primaryMuscle.value
          : this.primaryMuscle,
      secondaryMusclesJson: data.secondaryMusclesJson.present
          ? data.secondaryMusclesJson.value
          : this.secondaryMusclesJson,
      equipment: data.equipment.present ? data.equipment.value : this.equipment,
      movementType: data.movementType.present
          ? data.movementType.value
          : this.movementType,
      defaultRepMin: data.defaultRepMin.present
          ? data.defaultRepMin.value
          : this.defaultRepMin,
      defaultRepMax: data.defaultRepMax.present
          ? data.defaultRepMax.value
          : this.defaultRepMax,
      loadIncrementKg: data.loadIncrementKg.present
          ? data.loadIncrementKg.value
          : this.loadIncrementKg,
      cuesJson: data.cuesJson.present ? data.cuesJson.value : this.cuesJson,
      commonMistakesJson: data.commonMistakesJson.present
          ? data.commonMistakesJson.value
          : this.commonMistakesJson,
      isMostKnown: data.isMostKnown.present
          ? data.isMostKnown.value
          : this.isMostKnown,
      isBestPick: data.isBestPick.present
          ? data.isBestPick.value
          : this.isBestPick,
      evidenceNote: data.evidenceNote.present
          ? data.evidenceNote.value
          : this.evidenceNote,
      traditionalNote: data.traditionalNote.present
          ? data.traditionalNote.value
          : this.traditionalNote,
      swapSlugsJson: data.swapSlugsJson.present
          ? data.swapSlugsJson.value
          : this.swapSlugsJson,
      animationAssetKey: data.animationAssetKey.present
          ? data.animationAssetKey.value
          : this.animationAssetKey,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesTableData(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('primaryMuscle: $primaryMuscle, ')
          ..write('secondaryMusclesJson: $secondaryMusclesJson, ')
          ..write('equipment: $equipment, ')
          ..write('movementType: $movementType, ')
          ..write('defaultRepMin: $defaultRepMin, ')
          ..write('defaultRepMax: $defaultRepMax, ')
          ..write('loadIncrementKg: $loadIncrementKg, ')
          ..write('cuesJson: $cuesJson, ')
          ..write('commonMistakesJson: $commonMistakesJson, ')
          ..write('isMostKnown: $isMostKnown, ')
          ..write('isBestPick: $isBestPick, ')
          ..write('evidenceNote: $evidenceNote, ')
          ..write('traditionalNote: $traditionalNote, ')
          ..write('swapSlugsJson: $swapSlugsJson, ')
          ..write('animationAssetKey: $animationAssetKey, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    name,
    primaryMuscle,
    secondaryMusclesJson,
    equipment,
    movementType,
    defaultRepMin,
    defaultRepMax,
    loadIncrementKg,
    cuesJson,
    commonMistakesJson,
    isMostKnown,
    isBestPick,
    evidenceNote,
    traditionalNote,
    swapSlugsJson,
    animationAssetKey,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExercisesTableData &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.primaryMuscle == this.primaryMuscle &&
          other.secondaryMusclesJson == this.secondaryMusclesJson &&
          other.equipment == this.equipment &&
          other.movementType == this.movementType &&
          other.defaultRepMin == this.defaultRepMin &&
          other.defaultRepMax == this.defaultRepMax &&
          other.loadIncrementKg == this.loadIncrementKg &&
          other.cuesJson == this.cuesJson &&
          other.commonMistakesJson == this.commonMistakesJson &&
          other.isMostKnown == this.isMostKnown &&
          other.isBestPick == this.isBestPick &&
          other.evidenceNote == this.evidenceNote &&
          other.traditionalNote == this.traditionalNote &&
          other.swapSlugsJson == this.swapSlugsJson &&
          other.animationAssetKey == this.animationAssetKey &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class ExercisesTableCompanion extends UpdateCompanion<ExercisesTableData> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String> name;
  final Value<String> primaryMuscle;
  final Value<String> secondaryMusclesJson;
  final Value<String> equipment;
  final Value<String> movementType;
  final Value<int> defaultRepMin;
  final Value<int> defaultRepMax;
  final Value<double> loadIncrementKg;
  final Value<String> cuesJson;
  final Value<String> commonMistakesJson;
  final Value<bool> isMostKnown;
  final Value<bool> isBestPick;
  final Value<String> evidenceNote;
  final Value<String> traditionalNote;
  final Value<String> swapSlugsJson;
  final Value<String?> animationAssetKey;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ExercisesTableCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.primaryMuscle = const Value.absent(),
    this.secondaryMusclesJson = const Value.absent(),
    this.equipment = const Value.absent(),
    this.movementType = const Value.absent(),
    this.defaultRepMin = const Value.absent(),
    this.defaultRepMax = const Value.absent(),
    this.loadIncrementKg = const Value.absent(),
    this.cuesJson = const Value.absent(),
    this.commonMistakesJson = const Value.absent(),
    this.isMostKnown = const Value.absent(),
    this.isBestPick = const Value.absent(),
    this.evidenceNote = const Value.absent(),
    this.traditionalNote = const Value.absent(),
    this.swapSlugsJson = const Value.absent(),
    this.animationAssetKey = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisesTableCompanion.insert({
    required String id,
    required String slug,
    required String name,
    required String primaryMuscle,
    this.secondaryMusclesJson = const Value.absent(),
    required String equipment,
    required String movementType,
    this.defaultRepMin = const Value.absent(),
    this.defaultRepMax = const Value.absent(),
    this.loadIncrementKg = const Value.absent(),
    this.cuesJson = const Value.absent(),
    this.commonMistakesJson = const Value.absent(),
    this.isMostKnown = const Value.absent(),
    this.isBestPick = const Value.absent(),
    this.evidenceNote = const Value.absent(),
    this.traditionalNote = const Value.absent(),
    this.swapSlugsJson = const Value.absent(),
    this.animationAssetKey = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slug = Value(slug),
       name = Value(name),
       primaryMuscle = Value(primaryMuscle),
       equipment = Value(equipment),
       movementType = Value(movementType);
  static Insertable<ExercisesTableData> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? primaryMuscle,
    Expression<String>? secondaryMusclesJson,
    Expression<String>? equipment,
    Expression<String>? movementType,
    Expression<int>? defaultRepMin,
    Expression<int>? defaultRepMax,
    Expression<double>? loadIncrementKg,
    Expression<String>? cuesJson,
    Expression<String>? commonMistakesJson,
    Expression<bool>? isMostKnown,
    Expression<bool>? isBestPick,
    Expression<String>? evidenceNote,
    Expression<String>? traditionalNote,
    Expression<String>? swapSlugsJson,
    Expression<String>? animationAssetKey,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (primaryMuscle != null) 'primary_muscle': primaryMuscle,
      if (secondaryMusclesJson != null)
        'secondary_muscles_json': secondaryMusclesJson,
      if (equipment != null) 'equipment': equipment,
      if (movementType != null) 'movement_type': movementType,
      if (defaultRepMin != null) 'default_rep_min': defaultRepMin,
      if (defaultRepMax != null) 'default_rep_max': defaultRepMax,
      if (loadIncrementKg != null) 'load_increment_kg': loadIncrementKg,
      if (cuesJson != null) 'cues_json': cuesJson,
      if (commonMistakesJson != null)
        'common_mistakes_json': commonMistakesJson,
      if (isMostKnown != null) 'is_most_known': isMostKnown,
      if (isBestPick != null) 'is_best_pick': isBestPick,
      if (evidenceNote != null) 'evidence_note': evidenceNote,
      if (traditionalNote != null) 'traditional_note': traditionalNote,
      if (swapSlugsJson != null) 'swap_slugs_json': swapSlugsJson,
      if (animationAssetKey != null) 'animation_asset_key': animationAssetKey,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? slug,
    Value<String>? name,
    Value<String>? primaryMuscle,
    Value<String>? secondaryMusclesJson,
    Value<String>? equipment,
    Value<String>? movementType,
    Value<int>? defaultRepMin,
    Value<int>? defaultRepMax,
    Value<double>? loadIncrementKg,
    Value<String>? cuesJson,
    Value<String>? commonMistakesJson,
    Value<bool>? isMostKnown,
    Value<bool>? isBestPick,
    Value<String>? evidenceNote,
    Value<String>? traditionalNote,
    Value<String>? swapSlugsJson,
    Value<String?>? animationAssetKey,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ExercisesTableCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      primaryMuscle: primaryMuscle ?? this.primaryMuscle,
      secondaryMusclesJson: secondaryMusclesJson ?? this.secondaryMusclesJson,
      equipment: equipment ?? this.equipment,
      movementType: movementType ?? this.movementType,
      defaultRepMin: defaultRepMin ?? this.defaultRepMin,
      defaultRepMax: defaultRepMax ?? this.defaultRepMax,
      loadIncrementKg: loadIncrementKg ?? this.loadIncrementKg,
      cuesJson: cuesJson ?? this.cuesJson,
      commonMistakesJson: commonMistakesJson ?? this.commonMistakesJson,
      isMostKnown: isMostKnown ?? this.isMostKnown,
      isBestPick: isBestPick ?? this.isBestPick,
      evidenceNote: evidenceNote ?? this.evidenceNote,
      traditionalNote: traditionalNote ?? this.traditionalNote,
      swapSlugsJson: swapSlugsJson ?? this.swapSlugsJson,
      animationAssetKey: animationAssetKey ?? this.animationAssetKey,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (primaryMuscle.present) {
      map['primary_muscle'] = Variable<String>(primaryMuscle.value);
    }
    if (secondaryMusclesJson.present) {
      map['secondary_muscles_json'] = Variable<String>(
        secondaryMusclesJson.value,
      );
    }
    if (equipment.present) {
      map['equipment'] = Variable<String>(equipment.value);
    }
    if (movementType.present) {
      map['movement_type'] = Variable<String>(movementType.value);
    }
    if (defaultRepMin.present) {
      map['default_rep_min'] = Variable<int>(defaultRepMin.value);
    }
    if (defaultRepMax.present) {
      map['default_rep_max'] = Variable<int>(defaultRepMax.value);
    }
    if (loadIncrementKg.present) {
      map['load_increment_kg'] = Variable<double>(loadIncrementKg.value);
    }
    if (cuesJson.present) {
      map['cues_json'] = Variable<String>(cuesJson.value);
    }
    if (commonMistakesJson.present) {
      map['common_mistakes_json'] = Variable<String>(commonMistakesJson.value);
    }
    if (isMostKnown.present) {
      map['is_most_known'] = Variable<bool>(isMostKnown.value);
    }
    if (isBestPick.present) {
      map['is_best_pick'] = Variable<bool>(isBestPick.value);
    }
    if (evidenceNote.present) {
      map['evidence_note'] = Variable<String>(evidenceNote.value);
    }
    if (traditionalNote.present) {
      map['traditional_note'] = Variable<String>(traditionalNote.value);
    }
    if (swapSlugsJson.present) {
      map['swap_slugs_json'] = Variable<String>(swapSlugsJson.value);
    }
    if (animationAssetKey.present) {
      map['animation_asset_key'] = Variable<String>(animationAssetKey.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesTableCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('primaryMuscle: $primaryMuscle, ')
          ..write('secondaryMusclesJson: $secondaryMusclesJson, ')
          ..write('equipment: $equipment, ')
          ..write('movementType: $movementType, ')
          ..write('defaultRepMin: $defaultRepMin, ')
          ..write('defaultRepMax: $defaultRepMax, ')
          ..write('loadIncrementKg: $loadIncrementKg, ')
          ..write('cuesJson: $cuesJson, ')
          ..write('commonMistakesJson: $commonMistakesJson, ')
          ..write('isMostKnown: $isMostKnown, ')
          ..write('isBestPick: $isBestPick, ')
          ..write('evidenceNote: $evidenceNote, ')
          ..write('traditionalNote: $traditionalNote, ')
          ..write('swapSlugsJson: $swapSlugsJson, ')
          ..write('animationAssetKey: $animationAssetKey, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlansTableTable extends PlansTable
    with TableInfo<$PlansTableTable, PlansTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlansTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _splitTypeMeta = const VerificationMeta(
    'splitType',
  );
  @override
  late final GeneratedColumn<String> splitType = GeneratedColumn<String>(
    'split_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _daysPerWeekMeta = const VerificationMeta(
    'daysPerWeek',
  );
  @override
  late final GeneratedColumn<int> daysPerWeek = GeneratedColumn<int>(
    'days_per_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    splitType,
    isActive,
    daysPerWeek,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plans_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlansTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('split_type')) {
      context.handle(
        _splitTypeMeta,
        splitType.isAcceptableOrUnknown(data['split_type']!, _splitTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_splitTypeMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('days_per_week')) {
      context.handle(
        _daysPerWeekMeta,
        daysPerWeek.isAcceptableOrUnknown(
          data['days_per_week']!,
          _daysPerWeekMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlansTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlansTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      splitType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}split_type'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      daysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_per_week'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PlansTableTable createAlias(String alias) {
    return $PlansTableTable(attachedDatabase, alias);
  }
}

class PlansTableData extends DataClass implements Insertable<PlansTableData> {
  final String id;
  final String userId;
  final String name;
  final String splitType;
  final bool isActive;
  final int daysPerWeek;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PlansTableData({
    required this.id,
    required this.userId,
    required this.name,
    required this.splitType,
    required this.isActive,
    required this.daysPerWeek,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    map['split_type'] = Variable<String>(splitType);
    map['is_active'] = Variable<bool>(isActive);
    map['days_per_week'] = Variable<int>(daysPerWeek);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PlansTableCompanion toCompanion(bool nullToAbsent) {
    return PlansTableCompanion(
      id: Value(id),
      userId: Value(userId),
      name: Value(name),
      splitType: Value(splitType),
      isActive: Value(isActive),
      daysPerWeek: Value(daysPerWeek),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PlansTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlansTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      splitType: serializer.fromJson<String>(json['splitType']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      daysPerWeek: serializer.fromJson<int>(json['daysPerWeek']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'splitType': serializer.toJson<String>(splitType),
      'isActive': serializer.toJson<bool>(isActive),
      'daysPerWeek': serializer.toJson<int>(daysPerWeek),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PlansTableData copyWith({
    String? id,
    String? userId,
    String? name,
    String? splitType,
    bool? isActive,
    int? daysPerWeek,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PlansTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    splitType: splitType ?? this.splitType,
    isActive: isActive ?? this.isActive,
    daysPerWeek: daysPerWeek ?? this.daysPerWeek,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PlansTableData copyWithCompanion(PlansTableCompanion data) {
    return PlansTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      splitType: data.splitType.present ? data.splitType.value : this.splitType,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      daysPerWeek: data.daysPerWeek.present
          ? data.daysPerWeek.value
          : this.daysPerWeek,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlansTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('splitType: $splitType, ')
          ..write('isActive: $isActive, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    name,
    splitType,
    isActive,
    daysPerWeek,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlansTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.splitType == this.splitType &&
          other.isActive == this.isActive &&
          other.daysPerWeek == this.daysPerWeek &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PlansTableCompanion extends UpdateCompanion<PlansTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> name;
  final Value<String> splitType;
  final Value<bool> isActive;
  final Value<int> daysPerWeek;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PlansTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.splitType = const Value.absent(),
    this.isActive = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlansTableCompanion.insert({
    required String id,
    required String userId,
    required String name,
    required String splitType,
    this.isActive = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       name = Value(name),
       splitType = Value(splitType);
  static Insertable<PlansTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? splitType,
    Expression<bool>? isActive,
    Expression<int>? daysPerWeek,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (splitType != null) 'split_type': splitType,
      if (isActive != null) 'is_active': isActive,
      if (daysPerWeek != null) 'days_per_week': daysPerWeek,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlansTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? name,
    Value<String>? splitType,
    Value<bool>? isActive,
    Value<int>? daysPerWeek,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PlansTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      splitType: splitType ?? this.splitType,
      isActive: isActive ?? this.isActive,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (splitType.present) {
      map['split_type'] = Variable<String>(splitType.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (daysPerWeek.present) {
      map['days_per_week'] = Variable<int>(daysPerWeek.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlansTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('splitType: $splitType, ')
          ..write('isActive: $isActive, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanDaysTableTable extends PlanDaysTable
    with TableInfo<$PlanDaysTableTable, PlanDaysTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanDaysTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionTypeMeta = const VerificationMeta(
    'sessionType',
  );
  @override
  late final GeneratedColumn<String> sessionType = GeneratedColumn<String>(
    'session_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('full'),
  );
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    planId,
    name,
    sessionType,
    weekday,
    sortOrder,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_days_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanDaysTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('session_type')) {
      context.handle(
        _sessionTypeMeta,
        sessionType.isAcceptableOrUnknown(
          data['session_type']!,
          _sessionTypeMeta,
        ),
      );
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlanDaysTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanDaysTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sessionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_type'],
      )!,
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PlanDaysTableTable createAlias(String alias) {
    return $PlanDaysTableTable(attachedDatabase, alias);
  }
}

class PlanDaysTableData extends DataClass
    implements Insertable<PlanDaysTableData> {
  final String id;
  final String userId;
  final String planId;
  final String name;
  final String sessionType;
  final int? weekday;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PlanDaysTableData({
    required this.id,
    required this.userId,
    required this.planId,
    required this.name,
    required this.sessionType,
    this.weekday,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['plan_id'] = Variable<String>(planId);
    map['name'] = Variable<String>(name);
    map['session_type'] = Variable<String>(sessionType);
    if (!nullToAbsent || weekday != null) {
      map['weekday'] = Variable<int>(weekday);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PlanDaysTableCompanion toCompanion(bool nullToAbsent) {
    return PlanDaysTableCompanion(
      id: Value(id),
      userId: Value(userId),
      planId: Value(planId),
      name: Value(name),
      sessionType: Value(sessionType),
      weekday: weekday == null && nullToAbsent
          ? const Value.absent()
          : Value(weekday),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PlanDaysTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanDaysTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      planId: serializer.fromJson<String>(json['planId']),
      name: serializer.fromJson<String>(json['name']),
      sessionType: serializer.fromJson<String>(json['sessionType']),
      weekday: serializer.fromJson<int?>(json['weekday']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'planId': serializer.toJson<String>(planId),
      'name': serializer.toJson<String>(name),
      'sessionType': serializer.toJson<String>(sessionType),
      'weekday': serializer.toJson<int?>(weekday),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PlanDaysTableData copyWith({
    String? id,
    String? userId,
    String? planId,
    String? name,
    String? sessionType,
    Value<int?> weekday = const Value.absent(),
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PlanDaysTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    planId: planId ?? this.planId,
    name: name ?? this.name,
    sessionType: sessionType ?? this.sessionType,
    weekday: weekday.present ? weekday.value : this.weekday,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PlanDaysTableData copyWithCompanion(PlanDaysTableCompanion data) {
    return PlanDaysTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      planId: data.planId.present ? data.planId.value : this.planId,
      name: data.name.present ? data.name.value : this.name,
      sessionType: data.sessionType.present
          ? data.sessionType.value
          : this.sessionType,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanDaysTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('planId: $planId, ')
          ..write('name: $name, ')
          ..write('sessionType: $sessionType, ')
          ..write('weekday: $weekday, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    planId,
    name,
    sessionType,
    weekday,
    sortOrder,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanDaysTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.planId == this.planId &&
          other.name == this.name &&
          other.sessionType == this.sessionType &&
          other.weekday == this.weekday &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PlanDaysTableCompanion extends UpdateCompanion<PlanDaysTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> planId;
  final Value<String> name;
  final Value<String> sessionType;
  final Value<int?> weekday;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PlanDaysTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.planId = const Value.absent(),
    this.name = const Value.absent(),
    this.sessionType = const Value.absent(),
    this.weekday = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanDaysTableCompanion.insert({
    required String id,
    required String userId,
    required String planId,
    required String name,
    this.sessionType = const Value.absent(),
    this.weekday = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       planId = Value(planId),
       name = Value(name);
  static Insertable<PlanDaysTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? planId,
    Expression<String>? name,
    Expression<String>? sessionType,
    Expression<int>? weekday,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (planId != null) 'plan_id': planId,
      if (name != null) 'name': name,
      if (sessionType != null) 'session_type': sessionType,
      if (weekday != null) 'weekday': weekday,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanDaysTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? planId,
    Value<String>? name,
    Value<String>? sessionType,
    Value<int?>? weekday,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PlanDaysTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      planId: planId ?? this.planId,
      name: name ?? this.name,
      sessionType: sessionType ?? this.sessionType,
      weekday: weekday ?? this.weekday,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sessionType.present) {
      map['session_type'] = Variable<String>(sessionType.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanDaysTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('planId: $planId, ')
          ..write('name: $name, ')
          ..write('sessionType: $sessionType, ')
          ..write('weekday: $weekday, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanExercisesTableTable extends PlanExercisesTable
    with TableInfo<$PlanExercisesTableTable, PlanExercisesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanExercisesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planDayIdMeta = const VerificationMeta(
    'planDayId',
  );
  @override
  late final GeneratedColumn<String> planDayId = GeneratedColumn<String>(
    'plan_day_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseSlugMeta = const VerificationMeta(
    'exerciseSlug',
  );
  @override
  late final GeneratedColumn<String> exerciseSlug = GeneratedColumn<String>(
    'exercise_slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _targetSetsMeta = const VerificationMeta(
    'targetSets',
  );
  @override
  late final GeneratedColumn<int> targetSets = GeneratedColumn<int>(
    'target_sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _targetRepMinMeta = const VerificationMeta(
    'targetRepMin',
  );
  @override
  late final GeneratedColumn<int> targetRepMin = GeneratedColumn<int>(
    'target_rep_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _targetRepMaxMeta = const VerificationMeta(
    'targetRepMax',
  );
  @override
  late final GeneratedColumn<int> targetRepMax = GeneratedColumn<int>(
    'target_rep_max',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(12),
  );
  static const VerificationMeta _restSecMeta = const VerificationMeta(
    'restSec',
  );
  @override
  late final GeneratedColumn<int> restSec = GeneratedColumn<int>(
    'rest_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(180),
  );
  static const VerificationMeta _plateWeightOverrideKgMeta =
      const VerificationMeta('plateWeightOverrideKg');
  @override
  late final GeneratedColumn<double> plateWeightOverrideKg =
      GeneratedColumn<double>(
        'plate_weight_override_kg',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _supersetGroupMeta = const VerificationMeta(
    'supersetGroup',
  );
  @override
  late final GeneratedColumn<String> supersetGroup = GeneratedColumn<String>(
    'superset_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    planDayId,
    exerciseSlug,
    sortOrder,
    targetSets,
    targetRepMin,
    targetRepMax,
    restSec,
    plateWeightOverrideKg,
    supersetGroup,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_exercises_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanExercisesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('plan_day_id')) {
      context.handle(
        _planDayIdMeta,
        planDayId.isAcceptableOrUnknown(data['plan_day_id']!, _planDayIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planDayIdMeta);
    }
    if (data.containsKey('exercise_slug')) {
      context.handle(
        _exerciseSlugMeta,
        exerciseSlug.isAcceptableOrUnknown(
          data['exercise_slug']!,
          _exerciseSlugMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseSlugMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('target_sets')) {
      context.handle(
        _targetSetsMeta,
        targetSets.isAcceptableOrUnknown(data['target_sets']!, _targetSetsMeta),
      );
    }
    if (data.containsKey('target_rep_min')) {
      context.handle(
        _targetRepMinMeta,
        targetRepMin.isAcceptableOrUnknown(
          data['target_rep_min']!,
          _targetRepMinMeta,
        ),
      );
    }
    if (data.containsKey('target_rep_max')) {
      context.handle(
        _targetRepMaxMeta,
        targetRepMax.isAcceptableOrUnknown(
          data['target_rep_max']!,
          _targetRepMaxMeta,
        ),
      );
    }
    if (data.containsKey('rest_sec')) {
      context.handle(
        _restSecMeta,
        restSec.isAcceptableOrUnknown(data['rest_sec']!, _restSecMeta),
      );
    }
    if (data.containsKey('plate_weight_override_kg')) {
      context.handle(
        _plateWeightOverrideKgMeta,
        plateWeightOverrideKg.isAcceptableOrUnknown(
          data['plate_weight_override_kg']!,
          _plateWeightOverrideKgMeta,
        ),
      );
    }
    if (data.containsKey('superset_group')) {
      context.handle(
        _supersetGroupMeta,
        supersetGroup.isAcceptableOrUnknown(
          data['superset_group']!,
          _supersetGroupMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlanExercisesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanExercisesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      planDayId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_day_id'],
      )!,
      exerciseSlug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_slug'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      targetSets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_sets'],
      )!,
      targetRepMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_rep_min'],
      )!,
      targetRepMax: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_rep_max'],
      )!,
      restSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_sec'],
      )!,
      plateWeightOverrideKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}plate_weight_override_kg'],
      ),
      supersetGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}superset_group'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PlanExercisesTableTable createAlias(String alias) {
    return $PlanExercisesTableTable(attachedDatabase, alias);
  }
}

class PlanExercisesTableData extends DataClass
    implements Insertable<PlanExercisesTableData> {
  final String id;
  final String userId;
  final String planDayId;
  final String exerciseSlug;
  final int sortOrder;
  final int targetSets;
  final int targetRepMin;
  final int targetRepMax;
  final int restSec;
  final double? plateWeightOverrideKg;
  final String? supersetGroup;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PlanExercisesTableData({
    required this.id,
    required this.userId,
    required this.planDayId,
    required this.exerciseSlug,
    required this.sortOrder,
    required this.targetSets,
    required this.targetRepMin,
    required this.targetRepMax,
    required this.restSec,
    this.plateWeightOverrideKg,
    this.supersetGroup,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['plan_day_id'] = Variable<String>(planDayId);
    map['exercise_slug'] = Variable<String>(exerciseSlug);
    map['sort_order'] = Variable<int>(sortOrder);
    map['target_sets'] = Variable<int>(targetSets);
    map['target_rep_min'] = Variable<int>(targetRepMin);
    map['target_rep_max'] = Variable<int>(targetRepMax);
    map['rest_sec'] = Variable<int>(restSec);
    if (!nullToAbsent || plateWeightOverrideKg != null) {
      map['plate_weight_override_kg'] = Variable<double>(plateWeightOverrideKg);
    }
    if (!nullToAbsent || supersetGroup != null) {
      map['superset_group'] = Variable<String>(supersetGroup);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PlanExercisesTableCompanion toCompanion(bool nullToAbsent) {
    return PlanExercisesTableCompanion(
      id: Value(id),
      userId: Value(userId),
      planDayId: Value(planDayId),
      exerciseSlug: Value(exerciseSlug),
      sortOrder: Value(sortOrder),
      targetSets: Value(targetSets),
      targetRepMin: Value(targetRepMin),
      targetRepMax: Value(targetRepMax),
      restSec: Value(restSec),
      plateWeightOverrideKg: plateWeightOverrideKg == null && nullToAbsent
          ? const Value.absent()
          : Value(plateWeightOverrideKg),
      supersetGroup: supersetGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(supersetGroup),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PlanExercisesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanExercisesTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      planDayId: serializer.fromJson<String>(json['planDayId']),
      exerciseSlug: serializer.fromJson<String>(json['exerciseSlug']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      targetSets: serializer.fromJson<int>(json['targetSets']),
      targetRepMin: serializer.fromJson<int>(json['targetRepMin']),
      targetRepMax: serializer.fromJson<int>(json['targetRepMax']),
      restSec: serializer.fromJson<int>(json['restSec']),
      plateWeightOverrideKg: serializer.fromJson<double?>(
        json['plateWeightOverrideKg'],
      ),
      supersetGroup: serializer.fromJson<String?>(json['supersetGroup']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'planDayId': serializer.toJson<String>(planDayId),
      'exerciseSlug': serializer.toJson<String>(exerciseSlug),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'targetSets': serializer.toJson<int>(targetSets),
      'targetRepMin': serializer.toJson<int>(targetRepMin),
      'targetRepMax': serializer.toJson<int>(targetRepMax),
      'restSec': serializer.toJson<int>(restSec),
      'plateWeightOverrideKg': serializer.toJson<double?>(
        plateWeightOverrideKg,
      ),
      'supersetGroup': serializer.toJson<String?>(supersetGroup),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PlanExercisesTableData copyWith({
    String? id,
    String? userId,
    String? planDayId,
    String? exerciseSlug,
    int? sortOrder,
    int? targetSets,
    int? targetRepMin,
    int? targetRepMax,
    int? restSec,
    Value<double?> plateWeightOverrideKg = const Value.absent(),
    Value<String?> supersetGroup = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PlanExercisesTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    planDayId: planDayId ?? this.planDayId,
    exerciseSlug: exerciseSlug ?? this.exerciseSlug,
    sortOrder: sortOrder ?? this.sortOrder,
    targetSets: targetSets ?? this.targetSets,
    targetRepMin: targetRepMin ?? this.targetRepMin,
    targetRepMax: targetRepMax ?? this.targetRepMax,
    restSec: restSec ?? this.restSec,
    plateWeightOverrideKg: plateWeightOverrideKg.present
        ? plateWeightOverrideKg.value
        : this.plateWeightOverrideKg,
    supersetGroup: supersetGroup.present
        ? supersetGroup.value
        : this.supersetGroup,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PlanExercisesTableData copyWithCompanion(PlanExercisesTableCompanion data) {
    return PlanExercisesTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      planDayId: data.planDayId.present ? data.planDayId.value : this.planDayId,
      exerciseSlug: data.exerciseSlug.present
          ? data.exerciseSlug.value
          : this.exerciseSlug,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      targetSets: data.targetSets.present
          ? data.targetSets.value
          : this.targetSets,
      targetRepMin: data.targetRepMin.present
          ? data.targetRepMin.value
          : this.targetRepMin,
      targetRepMax: data.targetRepMax.present
          ? data.targetRepMax.value
          : this.targetRepMax,
      restSec: data.restSec.present ? data.restSec.value : this.restSec,
      plateWeightOverrideKg: data.plateWeightOverrideKg.present
          ? data.plateWeightOverrideKg.value
          : this.plateWeightOverrideKg,
      supersetGroup: data.supersetGroup.present
          ? data.supersetGroup.value
          : this.supersetGroup,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanExercisesTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('planDayId: $planDayId, ')
          ..write('exerciseSlug: $exerciseSlug, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('targetSets: $targetSets, ')
          ..write('targetRepMin: $targetRepMin, ')
          ..write('targetRepMax: $targetRepMax, ')
          ..write('restSec: $restSec, ')
          ..write('plateWeightOverrideKg: $plateWeightOverrideKg, ')
          ..write('supersetGroup: $supersetGroup, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    planDayId,
    exerciseSlug,
    sortOrder,
    targetSets,
    targetRepMin,
    targetRepMax,
    restSec,
    plateWeightOverrideKg,
    supersetGroup,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanExercisesTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.planDayId == this.planDayId &&
          other.exerciseSlug == this.exerciseSlug &&
          other.sortOrder == this.sortOrder &&
          other.targetSets == this.targetSets &&
          other.targetRepMin == this.targetRepMin &&
          other.targetRepMax == this.targetRepMax &&
          other.restSec == this.restSec &&
          other.plateWeightOverrideKg == this.plateWeightOverrideKg &&
          other.supersetGroup == this.supersetGroup &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PlanExercisesTableCompanion
    extends UpdateCompanion<PlanExercisesTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> planDayId;
  final Value<String> exerciseSlug;
  final Value<int> sortOrder;
  final Value<int> targetSets;
  final Value<int> targetRepMin;
  final Value<int> targetRepMax;
  final Value<int> restSec;
  final Value<double?> plateWeightOverrideKg;
  final Value<String?> supersetGroup;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PlanExercisesTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.planDayId = const Value.absent(),
    this.exerciseSlug = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.targetSets = const Value.absent(),
    this.targetRepMin = const Value.absent(),
    this.targetRepMax = const Value.absent(),
    this.restSec = const Value.absent(),
    this.plateWeightOverrideKg = const Value.absent(),
    this.supersetGroup = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanExercisesTableCompanion.insert({
    required String id,
    required String userId,
    required String planDayId,
    required String exerciseSlug,
    this.sortOrder = const Value.absent(),
    this.targetSets = const Value.absent(),
    this.targetRepMin = const Value.absent(),
    this.targetRepMax = const Value.absent(),
    this.restSec = const Value.absent(),
    this.plateWeightOverrideKg = const Value.absent(),
    this.supersetGroup = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       planDayId = Value(planDayId),
       exerciseSlug = Value(exerciseSlug);
  static Insertable<PlanExercisesTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? planDayId,
    Expression<String>? exerciseSlug,
    Expression<int>? sortOrder,
    Expression<int>? targetSets,
    Expression<int>? targetRepMin,
    Expression<int>? targetRepMax,
    Expression<int>? restSec,
    Expression<double>? plateWeightOverrideKg,
    Expression<String>? supersetGroup,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (planDayId != null) 'plan_day_id': planDayId,
      if (exerciseSlug != null) 'exercise_slug': exerciseSlug,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (targetSets != null) 'target_sets': targetSets,
      if (targetRepMin != null) 'target_rep_min': targetRepMin,
      if (targetRepMax != null) 'target_rep_max': targetRepMax,
      if (restSec != null) 'rest_sec': restSec,
      if (plateWeightOverrideKg != null)
        'plate_weight_override_kg': plateWeightOverrideKg,
      if (supersetGroup != null) 'superset_group': supersetGroup,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanExercisesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? planDayId,
    Value<String>? exerciseSlug,
    Value<int>? sortOrder,
    Value<int>? targetSets,
    Value<int>? targetRepMin,
    Value<int>? targetRepMax,
    Value<int>? restSec,
    Value<double?>? plateWeightOverrideKg,
    Value<String?>? supersetGroup,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PlanExercisesTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      planDayId: planDayId ?? this.planDayId,
      exerciseSlug: exerciseSlug ?? this.exerciseSlug,
      sortOrder: sortOrder ?? this.sortOrder,
      targetSets: targetSets ?? this.targetSets,
      targetRepMin: targetRepMin ?? this.targetRepMin,
      targetRepMax: targetRepMax ?? this.targetRepMax,
      restSec: restSec ?? this.restSec,
      plateWeightOverrideKg:
          plateWeightOverrideKg ?? this.plateWeightOverrideKg,
      supersetGroup: supersetGroup ?? this.supersetGroup,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (planDayId.present) {
      map['plan_day_id'] = Variable<String>(planDayId.value);
    }
    if (exerciseSlug.present) {
      map['exercise_slug'] = Variable<String>(exerciseSlug.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (targetSets.present) {
      map['target_sets'] = Variable<int>(targetSets.value);
    }
    if (targetRepMin.present) {
      map['target_rep_min'] = Variable<int>(targetRepMin.value);
    }
    if (targetRepMax.present) {
      map['target_rep_max'] = Variable<int>(targetRepMax.value);
    }
    if (restSec.present) {
      map['rest_sec'] = Variable<int>(restSec.value);
    }
    if (plateWeightOverrideKg.present) {
      map['plate_weight_override_kg'] = Variable<double>(
        plateWeightOverrideKg.value,
      );
    }
    if (supersetGroup.present) {
      map['superset_group'] = Variable<String>(supersetGroup.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanExercisesTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('planDayId: $planDayId, ')
          ..write('exerciseSlug: $exerciseSlug, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('targetSets: $targetSets, ')
          ..write('targetRepMin: $targetRepMin, ')
          ..write('targetRepMax: $targetRepMax, ')
          ..write('restSec: $restSec, ')
          ..write('plateWeightOverrideKg: $plateWeightOverrideKg, ')
          ..write('supersetGroup: $supersetGroup, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSessionsTableTable extends WorkoutSessionsTable
    with TableInfo<$WorkoutSessionsTableTable, WorkoutSessionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSessionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planDayIdMeta = const VerificationMeta(
    'planDayId',
  );
  @override
  late final GeneratedColumn<String> planDayId = GeneratedColumn<String>(
    'plan_day_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionTypeMeta = const VerificationMeta(
    'sessionType',
  );
  @override
  late final GeneratedColumn<String> sessionType = GeneratedColumn<String>(
    'session_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('full'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('in_progress'),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecMeta = const VerificationMeta(
    'durationSec',
  );
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
    'duration_sec',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalVolumeKgMeta = const VerificationMeta(
    'totalVolumeKg',
  );
  @override
  late final GeneratedColumn<double> totalVolumeKg = GeneratedColumn<double>(
    'total_volume_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _prCountMeta = const VerificationMeta(
    'prCount',
  );
  @override
  late final GeneratedColumn<int> prCount = GeneratedColumn<int>(
    'pr_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _treadmillMinutesMeta = const VerificationMeta(
    'treadmillMinutes',
  );
  @override
  late final GeneratedColumn<int> treadmillMinutes = GeneratedColumn<int>(
    'treadmill_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _treadmillKcalMeta = const VerificationMeta(
    'treadmillKcal',
  );
  @override
  late final GeneratedColumn<int> treadmillKcal = GeneratedColumn<int>(
    'treadmill_kcal',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    planId,
    planDayId,
    title,
    sessionType,
    status,
    startedAt,
    endedAt,
    durationSec,
    totalVolumeKg,
    prCount,
    treadmillMinutes,
    treadmillKcal,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSessionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    }
    if (data.containsKey('plan_day_id')) {
      context.handle(
        _planDayIdMeta,
        planDayId.isAcceptableOrUnknown(data['plan_day_id']!, _planDayIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('session_type')) {
      context.handle(
        _sessionTypeMeta,
        sessionType.isAcceptableOrUnknown(
          data['session_type']!,
          _sessionTypeMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('duration_sec')) {
      context.handle(
        _durationSecMeta,
        durationSec.isAcceptableOrUnknown(
          data['duration_sec']!,
          _durationSecMeta,
        ),
      );
    }
    if (data.containsKey('total_volume_kg')) {
      context.handle(
        _totalVolumeKgMeta,
        totalVolumeKg.isAcceptableOrUnknown(
          data['total_volume_kg']!,
          _totalVolumeKgMeta,
        ),
      );
    }
    if (data.containsKey('pr_count')) {
      context.handle(
        _prCountMeta,
        prCount.isAcceptableOrUnknown(data['pr_count']!, _prCountMeta),
      );
    }
    if (data.containsKey('treadmill_minutes')) {
      context.handle(
        _treadmillMinutesMeta,
        treadmillMinutes.isAcceptableOrUnknown(
          data['treadmill_minutes']!,
          _treadmillMinutesMeta,
        ),
      );
    }
    if (data.containsKey('treadmill_kcal')) {
      context.handle(
        _treadmillKcalMeta,
        treadmillKcal.isAcceptableOrUnknown(
          data['treadmill_kcal']!,
          _treadmillKcalMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSessionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSessionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      ),
      planDayId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_day_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      sessionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      durationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_sec'],
      ),
      totalVolumeKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_volume_kg'],
      )!,
      prCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pr_count'],
      )!,
      treadmillMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}treadmill_minutes'],
      ),
      treadmillKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}treadmill_kcal'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $WorkoutSessionsTableTable createAlias(String alias) {
    return $WorkoutSessionsTableTable(attachedDatabase, alias);
  }
}

class WorkoutSessionsTableData extends DataClass
    implements Insertable<WorkoutSessionsTableData> {
  final String id;
  final String userId;
  final String? planId;
  final String? planDayId;
  final String title;
  final String sessionType;
  final String status;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int? durationSec;
  final double totalVolumeKg;
  final int prCount;
  final int? treadmillMinutes;
  final int? treadmillKcal;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const WorkoutSessionsTableData({
    required this.id,
    required this.userId,
    this.planId,
    this.planDayId,
    required this.title,
    required this.sessionType,
    required this.status,
    required this.startedAt,
    this.endedAt,
    this.durationSec,
    required this.totalVolumeKg,
    required this.prCount,
    this.treadmillMinutes,
    this.treadmillKcal,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || planId != null) {
      map['plan_id'] = Variable<String>(planId);
    }
    if (!nullToAbsent || planDayId != null) {
      map['plan_day_id'] = Variable<String>(planDayId);
    }
    map['title'] = Variable<String>(title);
    map['session_type'] = Variable<String>(sessionType);
    map['status'] = Variable<String>(status);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || durationSec != null) {
      map['duration_sec'] = Variable<int>(durationSec);
    }
    map['total_volume_kg'] = Variable<double>(totalVolumeKg);
    map['pr_count'] = Variable<int>(prCount);
    if (!nullToAbsent || treadmillMinutes != null) {
      map['treadmill_minutes'] = Variable<int>(treadmillMinutes);
    }
    if (!nullToAbsent || treadmillKcal != null) {
      map['treadmill_kcal'] = Variable<int>(treadmillKcal);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  WorkoutSessionsTableCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      planId: planId == null && nullToAbsent
          ? const Value.absent()
          : Value(planId),
      planDayId: planDayId == null && nullToAbsent
          ? const Value.absent()
          : Value(planDayId),
      title: Value(title),
      sessionType: Value(sessionType),
      status: Value(status),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      durationSec: durationSec == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSec),
      totalVolumeKg: Value(totalVolumeKg),
      prCount: Value(prCount),
      treadmillMinutes: treadmillMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(treadmillMinutes),
      treadmillKcal: treadmillKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(treadmillKcal),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory WorkoutSessionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSessionsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      planId: serializer.fromJson<String?>(json['planId']),
      planDayId: serializer.fromJson<String?>(json['planDayId']),
      title: serializer.fromJson<String>(json['title']),
      sessionType: serializer.fromJson<String>(json['sessionType']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      durationSec: serializer.fromJson<int?>(json['durationSec']),
      totalVolumeKg: serializer.fromJson<double>(json['totalVolumeKg']),
      prCount: serializer.fromJson<int>(json['prCount']),
      treadmillMinutes: serializer.fromJson<int?>(json['treadmillMinutes']),
      treadmillKcal: serializer.fromJson<int?>(json['treadmillKcal']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'planId': serializer.toJson<String?>(planId),
      'planDayId': serializer.toJson<String?>(planDayId),
      'title': serializer.toJson<String>(title),
      'sessionType': serializer.toJson<String>(sessionType),
      'status': serializer.toJson<String>(status),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'durationSec': serializer.toJson<int?>(durationSec),
      'totalVolumeKg': serializer.toJson<double>(totalVolumeKg),
      'prCount': serializer.toJson<int>(prCount),
      'treadmillMinutes': serializer.toJson<int?>(treadmillMinutes),
      'treadmillKcal': serializer.toJson<int?>(treadmillKcal),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  WorkoutSessionsTableData copyWith({
    String? id,
    String? userId,
    Value<String?> planId = const Value.absent(),
    Value<String?> planDayId = const Value.absent(),
    String? title,
    String? sessionType,
    String? status,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<int?> durationSec = const Value.absent(),
    double? totalVolumeKg,
    int? prCount,
    Value<int?> treadmillMinutes = const Value.absent(),
    Value<int?> treadmillKcal = const Value.absent(),
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => WorkoutSessionsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    planId: planId.present ? planId.value : this.planId,
    planDayId: planDayId.present ? planDayId.value : this.planDayId,
    title: title ?? this.title,
    sessionType: sessionType ?? this.sessionType,
    status: status ?? this.status,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    durationSec: durationSec.present ? durationSec.value : this.durationSec,
    totalVolumeKg: totalVolumeKg ?? this.totalVolumeKg,
    prCount: prCount ?? this.prCount,
    treadmillMinutes: treadmillMinutes.present
        ? treadmillMinutes.value
        : this.treadmillMinutes,
    treadmillKcal: treadmillKcal.present
        ? treadmillKcal.value
        : this.treadmillKcal,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  WorkoutSessionsTableData copyWithCompanion(
    WorkoutSessionsTableCompanion data,
  ) {
    return WorkoutSessionsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      planId: data.planId.present ? data.planId.value : this.planId,
      planDayId: data.planDayId.present ? data.planDayId.value : this.planDayId,
      title: data.title.present ? data.title.value : this.title,
      sessionType: data.sessionType.present
          ? data.sessionType.value
          : this.sessionType,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      durationSec: data.durationSec.present
          ? data.durationSec.value
          : this.durationSec,
      totalVolumeKg: data.totalVolumeKg.present
          ? data.totalVolumeKg.value
          : this.totalVolumeKg,
      prCount: data.prCount.present ? data.prCount.value : this.prCount,
      treadmillMinutes: data.treadmillMinutes.present
          ? data.treadmillMinutes.value
          : this.treadmillMinutes,
      treadmillKcal: data.treadmillKcal.present
          ? data.treadmillKcal.value
          : this.treadmillKcal,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('planId: $planId, ')
          ..write('planDayId: $planDayId, ')
          ..write('title: $title, ')
          ..write('sessionType: $sessionType, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('durationSec: $durationSec, ')
          ..write('totalVolumeKg: $totalVolumeKg, ')
          ..write('prCount: $prCount, ')
          ..write('treadmillMinutes: $treadmillMinutes, ')
          ..write('treadmillKcal: $treadmillKcal, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    planId,
    planDayId,
    title,
    sessionType,
    status,
    startedAt,
    endedAt,
    durationSec,
    totalVolumeKg,
    prCount,
    treadmillMinutes,
    treadmillKcal,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSessionsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.planId == this.planId &&
          other.planDayId == this.planDayId &&
          other.title == this.title &&
          other.sessionType == this.sessionType &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.durationSec == this.durationSec &&
          other.totalVolumeKg == this.totalVolumeKg &&
          other.prCount == this.prCount &&
          other.treadmillMinutes == this.treadmillMinutes &&
          other.treadmillKcal == this.treadmillKcal &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class WorkoutSessionsTableCompanion
    extends UpdateCompanion<WorkoutSessionsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> planId;
  final Value<String?> planDayId;
  final Value<String> title;
  final Value<String> sessionType;
  final Value<String> status;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<int?> durationSec;
  final Value<double> totalVolumeKg;
  final Value<int> prCount;
  final Value<int?> treadmillMinutes;
  final Value<int?> treadmillKcal;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const WorkoutSessionsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.planId = const Value.absent(),
    this.planDayId = const Value.absent(),
    this.title = const Value.absent(),
    this.sessionType = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.totalVolumeKg = const Value.absent(),
    this.prCount = const Value.absent(),
    this.treadmillMinutes = const Value.absent(),
    this.treadmillKcal = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSessionsTableCompanion.insert({
    required String id,
    required String userId,
    this.planId = const Value.absent(),
    this.planDayId = const Value.absent(),
    required String title,
    this.sessionType = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.totalVolumeKg = const Value.absent(),
    this.prCount = const Value.absent(),
    this.treadmillMinutes = const Value.absent(),
    this.treadmillKcal = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       title = Value(title);
  static Insertable<WorkoutSessionsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? planId,
    Expression<String>? planDayId,
    Expression<String>? title,
    Expression<String>? sessionType,
    Expression<String>? status,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? durationSec,
    Expression<double>? totalVolumeKg,
    Expression<int>? prCount,
    Expression<int>? treadmillMinutes,
    Expression<int>? treadmillKcal,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (planId != null) 'plan_id': planId,
      if (planDayId != null) 'plan_day_id': planDayId,
      if (title != null) 'title': title,
      if (sessionType != null) 'session_type': sessionType,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (durationSec != null) 'duration_sec': durationSec,
      if (totalVolumeKg != null) 'total_volume_kg': totalVolumeKg,
      if (prCount != null) 'pr_count': prCount,
      if (treadmillMinutes != null) 'treadmill_minutes': treadmillMinutes,
      if (treadmillKcal != null) 'treadmill_kcal': treadmillKcal,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSessionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? planId,
    Value<String?>? planDayId,
    Value<String>? title,
    Value<String>? sessionType,
    Value<String>? status,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<int?>? durationSec,
    Value<double>? totalVolumeKg,
    Value<int>? prCount,
    Value<int?>? treadmillMinutes,
    Value<int?>? treadmillKcal,
    Value<String>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return WorkoutSessionsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      planId: planId ?? this.planId,
      planDayId: planDayId ?? this.planDayId,
      title: title ?? this.title,
      sessionType: sessionType ?? this.sessionType,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationSec: durationSec ?? this.durationSec,
      totalVolumeKg: totalVolumeKg ?? this.totalVolumeKg,
      prCount: prCount ?? this.prCount,
      treadmillMinutes: treadmillMinutes ?? this.treadmillMinutes,
      treadmillKcal: treadmillKcal ?? this.treadmillKcal,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (planDayId.present) {
      map['plan_day_id'] = Variable<String>(planDayId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (sessionType.present) {
      map['session_type'] = Variable<String>(sessionType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (totalVolumeKg.present) {
      map['total_volume_kg'] = Variable<double>(totalVolumeKg.value);
    }
    if (prCount.present) {
      map['pr_count'] = Variable<int>(prCount.value);
    }
    if (treadmillMinutes.present) {
      map['treadmill_minutes'] = Variable<int>(treadmillMinutes.value);
    }
    if (treadmillKcal.present) {
      map['treadmill_kcal'] = Variable<int>(treadmillKcal.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('planId: $planId, ')
          ..write('planDayId: $planDayId, ')
          ..write('title: $title, ')
          ..write('sessionType: $sessionType, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('durationSec: $durationSec, ')
          ..write('totalVolumeKg: $totalVolumeKg, ')
          ..write('prCount: $prCount, ')
          ..write('treadmillMinutes: $treadmillMinutes, ')
          ..write('treadmillKcal: $treadmillKcal, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionExercisesTableTable extends SessionExercisesTable
    with TableInfo<$SessionExercisesTableTable, SessionExercisesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionExercisesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseSlugMeta = const VerificationMeta(
    'exerciseSlug',
  );
  @override
  late final GeneratedColumn<String> exerciseSlug = GeneratedColumn<String>(
    'exercise_slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseNameSnapshotMeta =
      const VerificationMeta('exerciseNameSnapshot');
  @override
  late final GeneratedColumn<String> exerciseNameSnapshot =
      GeneratedColumn<String>(
        'exercise_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('not_started'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _targetSetsMeta = const VerificationMeta(
    'targetSets',
  );
  @override
  late final GeneratedColumn<int> targetSets = GeneratedColumn<int>(
    'target_sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _targetRepMinMeta = const VerificationMeta(
    'targetRepMin',
  );
  @override
  late final GeneratedColumn<int> targetRepMin = GeneratedColumn<int>(
    'target_rep_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _targetRepMaxMeta = const VerificationMeta(
    'targetRepMax',
  );
  @override
  late final GeneratedColumn<int> targetRepMax = GeneratedColumn<int>(
    'target_rep_max',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(12),
  );
  static const VerificationMeta _restSecMeta = const VerificationMeta(
    'restSec',
  );
  @override
  late final GeneratedColumn<int> restSec = GeneratedColumn<int>(
    'rest_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(180),
  );
  static const VerificationMeta _plateWeightOverrideKgMeta =
      const VerificationMeta('plateWeightOverrideKg');
  @override
  late final GeneratedColumn<double> plateWeightOverrideKg =
      GeneratedColumn<double>(
        'plate_weight_override_kg',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    sessionId,
    exerciseSlug,
    exerciseNameSnapshot,
    status,
    sortOrder,
    targetSets,
    targetRepMin,
    targetRepMax,
    restSec,
    plateWeightOverrideKg,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_exercises_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionExercisesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_slug')) {
      context.handle(
        _exerciseSlugMeta,
        exerciseSlug.isAcceptableOrUnknown(
          data['exercise_slug']!,
          _exerciseSlugMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseSlugMeta);
    }
    if (data.containsKey('exercise_name_snapshot')) {
      context.handle(
        _exerciseNameSnapshotMeta,
        exerciseNameSnapshot.isAcceptableOrUnknown(
          data['exercise_name_snapshot']!,
          _exerciseNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseNameSnapshotMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('target_sets')) {
      context.handle(
        _targetSetsMeta,
        targetSets.isAcceptableOrUnknown(data['target_sets']!, _targetSetsMeta),
      );
    }
    if (data.containsKey('target_rep_min')) {
      context.handle(
        _targetRepMinMeta,
        targetRepMin.isAcceptableOrUnknown(
          data['target_rep_min']!,
          _targetRepMinMeta,
        ),
      );
    }
    if (data.containsKey('target_rep_max')) {
      context.handle(
        _targetRepMaxMeta,
        targetRepMax.isAcceptableOrUnknown(
          data['target_rep_max']!,
          _targetRepMaxMeta,
        ),
      );
    }
    if (data.containsKey('rest_sec')) {
      context.handle(
        _restSecMeta,
        restSec.isAcceptableOrUnknown(data['rest_sec']!, _restSecMeta),
      );
    }
    if (data.containsKey('plate_weight_override_kg')) {
      context.handle(
        _plateWeightOverrideKgMeta,
        plateWeightOverrideKg.isAcceptableOrUnknown(
          data['plate_weight_override_kg']!,
          _plateWeightOverrideKgMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionExercisesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionExercisesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseSlug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_slug'],
      )!,
      exerciseNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_name_snapshot'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      targetSets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_sets'],
      )!,
      targetRepMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_rep_min'],
      )!,
      targetRepMax: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_rep_max'],
      )!,
      restSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_sec'],
      )!,
      plateWeightOverrideKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}plate_weight_override_kg'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $SessionExercisesTableTable createAlias(String alias) {
    return $SessionExercisesTableTable(attachedDatabase, alias);
  }
}

class SessionExercisesTableData extends DataClass
    implements Insertable<SessionExercisesTableData> {
  final String id;
  final String userId;
  final String sessionId;
  final String exerciseSlug;
  final String exerciseNameSnapshot;
  final String status;
  final int sortOrder;
  final int targetSets;
  final int targetRepMin;
  final int targetRepMax;
  final int restSec;
  final double? plateWeightOverrideKg;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const SessionExercisesTableData({
    required this.id,
    required this.userId,
    required this.sessionId,
    required this.exerciseSlug,
    required this.exerciseNameSnapshot,
    required this.status,
    required this.sortOrder,
    required this.targetSets,
    required this.targetRepMin,
    required this.targetRepMax,
    required this.restSec,
    this.plateWeightOverrideKg,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_slug'] = Variable<String>(exerciseSlug);
    map['exercise_name_snapshot'] = Variable<String>(exerciseNameSnapshot);
    map['status'] = Variable<String>(status);
    map['sort_order'] = Variable<int>(sortOrder);
    map['target_sets'] = Variable<int>(targetSets);
    map['target_rep_min'] = Variable<int>(targetRepMin);
    map['target_rep_max'] = Variable<int>(targetRepMax);
    map['rest_sec'] = Variable<int>(restSec);
    if (!nullToAbsent || plateWeightOverrideKg != null) {
      map['plate_weight_override_kg'] = Variable<double>(plateWeightOverrideKg);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  SessionExercisesTableCompanion toCompanion(bool nullToAbsent) {
    return SessionExercisesTableCompanion(
      id: Value(id),
      userId: Value(userId),
      sessionId: Value(sessionId),
      exerciseSlug: Value(exerciseSlug),
      exerciseNameSnapshot: Value(exerciseNameSnapshot),
      status: Value(status),
      sortOrder: Value(sortOrder),
      targetSets: Value(targetSets),
      targetRepMin: Value(targetRepMin),
      targetRepMax: Value(targetRepMax),
      restSec: Value(restSec),
      plateWeightOverrideKg: plateWeightOverrideKg == null && nullToAbsent
          ? const Value.absent()
          : Value(plateWeightOverrideKg),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory SessionExercisesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionExercisesTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseSlug: serializer.fromJson<String>(json['exerciseSlug']),
      exerciseNameSnapshot: serializer.fromJson<String>(
        json['exerciseNameSnapshot'],
      ),
      status: serializer.fromJson<String>(json['status']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      targetSets: serializer.fromJson<int>(json['targetSets']),
      targetRepMin: serializer.fromJson<int>(json['targetRepMin']),
      targetRepMax: serializer.fromJson<int>(json['targetRepMax']),
      restSec: serializer.fromJson<int>(json['restSec']),
      plateWeightOverrideKg: serializer.fromJson<double?>(
        json['plateWeightOverrideKg'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseSlug': serializer.toJson<String>(exerciseSlug),
      'exerciseNameSnapshot': serializer.toJson<String>(exerciseNameSnapshot),
      'status': serializer.toJson<String>(status),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'targetSets': serializer.toJson<int>(targetSets),
      'targetRepMin': serializer.toJson<int>(targetRepMin),
      'targetRepMax': serializer.toJson<int>(targetRepMax),
      'restSec': serializer.toJson<int>(restSec),
      'plateWeightOverrideKg': serializer.toJson<double?>(
        plateWeightOverrideKg,
      ),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  SessionExercisesTableData copyWith({
    String? id,
    String? userId,
    String? sessionId,
    String? exerciseSlug,
    String? exerciseNameSnapshot,
    String? status,
    int? sortOrder,
    int? targetSets,
    int? targetRepMin,
    int? targetRepMax,
    int? restSec,
    Value<double?> plateWeightOverrideKg = const Value.absent(),
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => SessionExercisesTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    sessionId: sessionId ?? this.sessionId,
    exerciseSlug: exerciseSlug ?? this.exerciseSlug,
    exerciseNameSnapshot: exerciseNameSnapshot ?? this.exerciseNameSnapshot,
    status: status ?? this.status,
    sortOrder: sortOrder ?? this.sortOrder,
    targetSets: targetSets ?? this.targetSets,
    targetRepMin: targetRepMin ?? this.targetRepMin,
    targetRepMax: targetRepMax ?? this.targetRepMax,
    restSec: restSec ?? this.restSec,
    plateWeightOverrideKg: plateWeightOverrideKg.present
        ? plateWeightOverrideKg.value
        : this.plateWeightOverrideKg,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  SessionExercisesTableData copyWithCompanion(
    SessionExercisesTableCompanion data,
  ) {
    return SessionExercisesTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseSlug: data.exerciseSlug.present
          ? data.exerciseSlug.value
          : this.exerciseSlug,
      exerciseNameSnapshot: data.exerciseNameSnapshot.present
          ? data.exerciseNameSnapshot.value
          : this.exerciseNameSnapshot,
      status: data.status.present ? data.status.value : this.status,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      targetSets: data.targetSets.present
          ? data.targetSets.value
          : this.targetSets,
      targetRepMin: data.targetRepMin.present
          ? data.targetRepMin.value
          : this.targetRepMin,
      targetRepMax: data.targetRepMax.present
          ? data.targetRepMax.value
          : this.targetRepMax,
      restSec: data.restSec.present ? data.restSec.value : this.restSec,
      plateWeightOverrideKg: data.plateWeightOverrideKg.present
          ? data.plateWeightOverrideKg.value
          : this.plateWeightOverrideKg,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionExercisesTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseSlug: $exerciseSlug, ')
          ..write('exerciseNameSnapshot: $exerciseNameSnapshot, ')
          ..write('status: $status, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('targetSets: $targetSets, ')
          ..write('targetRepMin: $targetRepMin, ')
          ..write('targetRepMax: $targetRepMax, ')
          ..write('restSec: $restSec, ')
          ..write('plateWeightOverrideKg: $plateWeightOverrideKg, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    sessionId,
    exerciseSlug,
    exerciseNameSnapshot,
    status,
    sortOrder,
    targetSets,
    targetRepMin,
    targetRepMax,
    restSec,
    plateWeightOverrideKg,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionExercisesTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.sessionId == this.sessionId &&
          other.exerciseSlug == this.exerciseSlug &&
          other.exerciseNameSnapshot == this.exerciseNameSnapshot &&
          other.status == this.status &&
          other.sortOrder == this.sortOrder &&
          other.targetSets == this.targetSets &&
          other.targetRepMin == this.targetRepMin &&
          other.targetRepMax == this.targetRepMax &&
          other.restSec == this.restSec &&
          other.plateWeightOverrideKg == this.plateWeightOverrideKg &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class SessionExercisesTableCompanion
    extends UpdateCompanion<SessionExercisesTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> sessionId;
  final Value<String> exerciseSlug;
  final Value<String> exerciseNameSnapshot;
  final Value<String> status;
  final Value<int> sortOrder;
  final Value<int> targetSets;
  final Value<int> targetRepMin;
  final Value<int> targetRepMax;
  final Value<int> restSec;
  final Value<double?> plateWeightOverrideKg;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const SessionExercisesTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseSlug = const Value.absent(),
    this.exerciseNameSnapshot = const Value.absent(),
    this.status = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.targetSets = const Value.absent(),
    this.targetRepMin = const Value.absent(),
    this.targetRepMax = const Value.absent(),
    this.restSec = const Value.absent(),
    this.plateWeightOverrideKg = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionExercisesTableCompanion.insert({
    required String id,
    required String userId,
    required String sessionId,
    required String exerciseSlug,
    required String exerciseNameSnapshot,
    this.status = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.targetSets = const Value.absent(),
    this.targetRepMin = const Value.absent(),
    this.targetRepMax = const Value.absent(),
    this.restSec = const Value.absent(),
    this.plateWeightOverrideKg = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       sessionId = Value(sessionId),
       exerciseSlug = Value(exerciseSlug),
       exerciseNameSnapshot = Value(exerciseNameSnapshot);
  static Insertable<SessionExercisesTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? sessionId,
    Expression<String>? exerciseSlug,
    Expression<String>? exerciseNameSnapshot,
    Expression<String>? status,
    Expression<int>? sortOrder,
    Expression<int>? targetSets,
    Expression<int>? targetRepMin,
    Expression<int>? targetRepMax,
    Expression<int>? restSec,
    Expression<double>? plateWeightOverrideKg,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseSlug != null) 'exercise_slug': exerciseSlug,
      if (exerciseNameSnapshot != null)
        'exercise_name_snapshot': exerciseNameSnapshot,
      if (status != null) 'status': status,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (targetSets != null) 'target_sets': targetSets,
      if (targetRepMin != null) 'target_rep_min': targetRepMin,
      if (targetRepMax != null) 'target_rep_max': targetRepMax,
      if (restSec != null) 'rest_sec': restSec,
      if (plateWeightOverrideKg != null)
        'plate_weight_override_kg': plateWeightOverrideKg,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionExercisesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? sessionId,
    Value<String>? exerciseSlug,
    Value<String>? exerciseNameSnapshot,
    Value<String>? status,
    Value<int>? sortOrder,
    Value<int>? targetSets,
    Value<int>? targetRepMin,
    Value<int>? targetRepMax,
    Value<int>? restSec,
    Value<double?>? plateWeightOverrideKg,
    Value<String>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return SessionExercisesTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      sessionId: sessionId ?? this.sessionId,
      exerciseSlug: exerciseSlug ?? this.exerciseSlug,
      exerciseNameSnapshot: exerciseNameSnapshot ?? this.exerciseNameSnapshot,
      status: status ?? this.status,
      sortOrder: sortOrder ?? this.sortOrder,
      targetSets: targetSets ?? this.targetSets,
      targetRepMin: targetRepMin ?? this.targetRepMin,
      targetRepMax: targetRepMax ?? this.targetRepMax,
      restSec: restSec ?? this.restSec,
      plateWeightOverrideKg:
          plateWeightOverrideKg ?? this.plateWeightOverrideKg,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseSlug.present) {
      map['exercise_slug'] = Variable<String>(exerciseSlug.value);
    }
    if (exerciseNameSnapshot.present) {
      map['exercise_name_snapshot'] = Variable<String>(
        exerciseNameSnapshot.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (targetSets.present) {
      map['target_sets'] = Variable<int>(targetSets.value);
    }
    if (targetRepMin.present) {
      map['target_rep_min'] = Variable<int>(targetRepMin.value);
    }
    if (targetRepMax.present) {
      map['target_rep_max'] = Variable<int>(targetRepMax.value);
    }
    if (restSec.present) {
      map['rest_sec'] = Variable<int>(restSec.value);
    }
    if (plateWeightOverrideKg.present) {
      map['plate_weight_override_kg'] = Variable<double>(
        plateWeightOverrideKg.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionExercisesTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseSlug: $exerciseSlug, ')
          ..write('exerciseNameSnapshot: $exerciseNameSnapshot, ')
          ..write('status: $status, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('targetSets: $targetSets, ')
          ..write('targetRepMin: $targetRepMin, ')
          ..write('targetRepMax: $targetRepMax, ')
          ..write('restSec: $restSec, ')
          ..write('plateWeightOverrideKg: $plateWeightOverrideKg, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SetsTableTable extends SetsTable
    with TableInfo<$SetsTableTable, SetsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SetsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionExerciseIdMeta = const VerificationMeta(
    'sessionExerciseId',
  );
  @override
  late final GeneratedColumn<String> sessionExerciseId =
      GeneratedColumn<String>(
        'session_exercise_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _setNumberMeta = const VerificationMeta(
    'setNumber',
  );
  @override
  late final GeneratedColumn<int> setNumber = GeneratedColumn<int>(
    'set_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayUnitMeta = const VerificationMeta(
    'displayUnit',
  );
  @override
  late final GeneratedColumn<String> displayUnit = GeneratedColumn<String>(
    'display_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kg'),
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rirMeta = const VerificationMeta('rir');
  @override
  late final GeneratedColumn<int> rir = GeneratedColumn<int>(
    'rir',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _formBrokeMeta = const VerificationMeta(
    'formBroke',
  );
  @override
  late final GeneratedColumn<bool> formBroke = GeneratedColumn<bool>(
    'form_broke',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("form_broke" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isWarmupMeta = const VerificationMeta(
    'isWarmup',
  );
  @override
  late final GeneratedColumn<bool> isWarmup = GeneratedColumn<bool>(
    'is_warmup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_warmup" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isPrMeta = const VerificationMeta('isPr');
  @override
  late final GeneratedColumn<bool> isPr = GeneratedColumn<bool>(
    'is_pr',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_pr" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    sessionExerciseId,
    setNumber,
    weightKg,
    displayUnit,
    reps,
    rir,
    formBroke,
    isWarmup,
    isPr,
    completedAt,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sets_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SetsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('session_exercise_id')) {
      context.handle(
        _sessionExerciseIdMeta,
        sessionExerciseId.isAcceptableOrUnknown(
          data['session_exercise_id']!,
          _sessionExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionExerciseIdMeta);
    }
    if (data.containsKey('set_number')) {
      context.handle(
        _setNumberMeta,
        setNumber.isAcceptableOrUnknown(data['set_number']!, _setNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_setNumberMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    } else if (isInserting) {
      context.missing(_weightKgMeta);
    }
    if (data.containsKey('display_unit')) {
      context.handle(
        _displayUnitMeta,
        displayUnit.isAcceptableOrUnknown(
          data['display_unit']!,
          _displayUnitMeta,
        ),
      );
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('rir')) {
      context.handle(
        _rirMeta,
        rir.isAcceptableOrUnknown(data['rir']!, _rirMeta),
      );
    }
    if (data.containsKey('form_broke')) {
      context.handle(
        _formBrokeMeta,
        formBroke.isAcceptableOrUnknown(data['form_broke']!, _formBrokeMeta),
      );
    }
    if (data.containsKey('is_warmup')) {
      context.handle(
        _isWarmupMeta,
        isWarmup.isAcceptableOrUnknown(data['is_warmup']!, _isWarmupMeta),
      );
    }
    if (data.containsKey('is_pr')) {
      context.handle(
        _isPrMeta,
        isPr.isAcceptableOrUnknown(data['is_pr']!, _isPrMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SetsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SetsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      sessionExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_exercise_id'],
      )!,
      setNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_number'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      )!,
      displayUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_unit'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      rir: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rir'],
      ),
      formBroke: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}form_broke'],
      )!,
      isWarmup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_warmup'],
      )!,
      isPr: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_pr'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $SetsTableTable createAlias(String alias) {
    return $SetsTableTable(attachedDatabase, alias);
  }
}

class SetsTableData extends DataClass implements Insertable<SetsTableData> {
  final String id;
  final String userId;
  final String sessionExerciseId;
  final int setNumber;
  final double weightKg;
  final String displayUnit;
  final int reps;
  final int? rir;
  final bool formBroke;
  final bool isWarmup;
  final bool isPr;
  final DateTime completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const SetsTableData({
    required this.id,
    required this.userId,
    required this.sessionExerciseId,
    required this.setNumber,
    required this.weightKg,
    required this.displayUnit,
    required this.reps,
    this.rir,
    required this.formBroke,
    required this.isWarmup,
    required this.isPr,
    required this.completedAt,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['session_exercise_id'] = Variable<String>(sessionExerciseId);
    map['set_number'] = Variable<int>(setNumber);
    map['weight_kg'] = Variable<double>(weightKg);
    map['display_unit'] = Variable<String>(displayUnit);
    map['reps'] = Variable<int>(reps);
    if (!nullToAbsent || rir != null) {
      map['rir'] = Variable<int>(rir);
    }
    map['form_broke'] = Variable<bool>(formBroke);
    map['is_warmup'] = Variable<bool>(isWarmup);
    map['is_pr'] = Variable<bool>(isPr);
    map['completed_at'] = Variable<DateTime>(completedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  SetsTableCompanion toCompanion(bool nullToAbsent) {
    return SetsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      sessionExerciseId: Value(sessionExerciseId),
      setNumber: Value(setNumber),
      weightKg: Value(weightKg),
      displayUnit: Value(displayUnit),
      reps: Value(reps),
      rir: rir == null && nullToAbsent ? const Value.absent() : Value(rir),
      formBroke: Value(formBroke),
      isWarmup: Value(isWarmup),
      isPr: Value(isPr),
      completedAt: Value(completedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory SetsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SetsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      sessionExerciseId: serializer.fromJson<String>(json['sessionExerciseId']),
      setNumber: serializer.fromJson<int>(json['setNumber']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      displayUnit: serializer.fromJson<String>(json['displayUnit']),
      reps: serializer.fromJson<int>(json['reps']),
      rir: serializer.fromJson<int?>(json['rir']),
      formBroke: serializer.fromJson<bool>(json['formBroke']),
      isWarmup: serializer.fromJson<bool>(json['isWarmup']),
      isPr: serializer.fromJson<bool>(json['isPr']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'sessionExerciseId': serializer.toJson<String>(sessionExerciseId),
      'setNumber': serializer.toJson<int>(setNumber),
      'weightKg': serializer.toJson<double>(weightKg),
      'displayUnit': serializer.toJson<String>(displayUnit),
      'reps': serializer.toJson<int>(reps),
      'rir': serializer.toJson<int?>(rir),
      'formBroke': serializer.toJson<bool>(formBroke),
      'isWarmup': serializer.toJson<bool>(isWarmup),
      'isPr': serializer.toJson<bool>(isPr),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  SetsTableData copyWith({
    String? id,
    String? userId,
    String? sessionExerciseId,
    int? setNumber,
    double? weightKg,
    String? displayUnit,
    int? reps,
    Value<int?> rir = const Value.absent(),
    bool? formBroke,
    bool? isWarmup,
    bool? isPr,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => SetsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    sessionExerciseId: sessionExerciseId ?? this.sessionExerciseId,
    setNumber: setNumber ?? this.setNumber,
    weightKg: weightKg ?? this.weightKg,
    displayUnit: displayUnit ?? this.displayUnit,
    reps: reps ?? this.reps,
    rir: rir.present ? rir.value : this.rir,
    formBroke: formBroke ?? this.formBroke,
    isWarmup: isWarmup ?? this.isWarmup,
    isPr: isPr ?? this.isPr,
    completedAt: completedAt ?? this.completedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  SetsTableData copyWithCompanion(SetsTableCompanion data) {
    return SetsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      sessionExerciseId: data.sessionExerciseId.present
          ? data.sessionExerciseId.value
          : this.sessionExerciseId,
      setNumber: data.setNumber.present ? data.setNumber.value : this.setNumber,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      displayUnit: data.displayUnit.present
          ? data.displayUnit.value
          : this.displayUnit,
      reps: data.reps.present ? data.reps.value : this.reps,
      rir: data.rir.present ? data.rir.value : this.rir,
      formBroke: data.formBroke.present ? data.formBroke.value : this.formBroke,
      isWarmup: data.isWarmup.present ? data.isWarmup.value : this.isWarmup,
      isPr: data.isPr.present ? data.isPr.value : this.isPr,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SetsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('sessionExerciseId: $sessionExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('weightKg: $weightKg, ')
          ..write('displayUnit: $displayUnit, ')
          ..write('reps: $reps, ')
          ..write('rir: $rir, ')
          ..write('formBroke: $formBroke, ')
          ..write('isWarmup: $isWarmup, ')
          ..write('isPr: $isPr, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    sessionExerciseId,
    setNumber,
    weightKg,
    displayUnit,
    reps,
    rir,
    formBroke,
    isWarmup,
    isPr,
    completedAt,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.sessionExerciseId == this.sessionExerciseId &&
          other.setNumber == this.setNumber &&
          other.weightKg == this.weightKg &&
          other.displayUnit == this.displayUnit &&
          other.reps == this.reps &&
          other.rir == this.rir &&
          other.formBroke == this.formBroke &&
          other.isWarmup == this.isWarmup &&
          other.isPr == this.isPr &&
          other.completedAt == this.completedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class SetsTableCompanion extends UpdateCompanion<SetsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> sessionExerciseId;
  final Value<int> setNumber;
  final Value<double> weightKg;
  final Value<String> displayUnit;
  final Value<int> reps;
  final Value<int?> rir;
  final Value<bool> formBroke;
  final Value<bool> isWarmup;
  final Value<bool> isPr;
  final Value<DateTime> completedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const SetsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.sessionExerciseId = const Value.absent(),
    this.setNumber = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.displayUnit = const Value.absent(),
    this.reps = const Value.absent(),
    this.rir = const Value.absent(),
    this.formBroke = const Value.absent(),
    this.isWarmup = const Value.absent(),
    this.isPr = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SetsTableCompanion.insert({
    required String id,
    required String userId,
    required String sessionExerciseId,
    required int setNumber,
    required double weightKg,
    this.displayUnit = const Value.absent(),
    required int reps,
    this.rir = const Value.absent(),
    this.formBroke = const Value.absent(),
    this.isWarmup = const Value.absent(),
    this.isPr = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       sessionExerciseId = Value(sessionExerciseId),
       setNumber = Value(setNumber),
       weightKg = Value(weightKg),
       reps = Value(reps);
  static Insertable<SetsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? sessionExerciseId,
    Expression<int>? setNumber,
    Expression<double>? weightKg,
    Expression<String>? displayUnit,
    Expression<int>? reps,
    Expression<int>? rir,
    Expression<bool>? formBroke,
    Expression<bool>? isWarmup,
    Expression<bool>? isPr,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (sessionExerciseId != null) 'session_exercise_id': sessionExerciseId,
      if (setNumber != null) 'set_number': setNumber,
      if (weightKg != null) 'weight_kg': weightKg,
      if (displayUnit != null) 'display_unit': displayUnit,
      if (reps != null) 'reps': reps,
      if (rir != null) 'rir': rir,
      if (formBroke != null) 'form_broke': formBroke,
      if (isWarmup != null) 'is_warmup': isWarmup,
      if (isPr != null) 'is_pr': isPr,
      if (completedAt != null) 'completed_at': completedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SetsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? sessionExerciseId,
    Value<int>? setNumber,
    Value<double>? weightKg,
    Value<String>? displayUnit,
    Value<int>? reps,
    Value<int?>? rir,
    Value<bool>? formBroke,
    Value<bool>? isWarmup,
    Value<bool>? isPr,
    Value<DateTime>? completedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return SetsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      sessionExerciseId: sessionExerciseId ?? this.sessionExerciseId,
      setNumber: setNumber ?? this.setNumber,
      weightKg: weightKg ?? this.weightKg,
      displayUnit: displayUnit ?? this.displayUnit,
      reps: reps ?? this.reps,
      rir: rir ?? this.rir,
      formBroke: formBroke ?? this.formBroke,
      isWarmup: isWarmup ?? this.isWarmup,
      isPr: isPr ?? this.isPr,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (sessionExerciseId.present) {
      map['session_exercise_id'] = Variable<String>(sessionExerciseId.value);
    }
    if (setNumber.present) {
      map['set_number'] = Variable<int>(setNumber.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (displayUnit.present) {
      map['display_unit'] = Variable<String>(displayUnit.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (rir.present) {
      map['rir'] = Variable<int>(rir.value);
    }
    if (formBroke.present) {
      map['form_broke'] = Variable<bool>(formBroke.value);
    }
    if (isWarmup.present) {
      map['is_warmup'] = Variable<bool>(isWarmup.value);
    }
    if (isPr.present) {
      map['is_pr'] = Variable<bool>(isPr.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SetsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('sessionExerciseId: $sessionExerciseId, ')
          ..write('setNumber: $setNumber, ')
          ..write('weightKg: $weightKg, ')
          ..write('displayUnit: $displayUnit, ')
          ..write('reps: $reps, ')
          ..write('rir: $rir, ')
          ..write('formBroke: $formBroke, ')
          ..write('isWarmup: $isWarmup, ')
          ..write('isPr: $isPr, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoodsTableTable extends FoodsTable
    with TableInfo<$FoodsTableTable, FoodsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _externalIdMeta = const VerificationMeta(
    'externalId',
  );
  @override
  late final GeneratedColumn<String> externalId = GeneratedColumn<String>(
    'external_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _barcodeMeta = const VerificationMeta(
    'barcode',
  );
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
    'barcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cookingMethodMeta = const VerificationMeta(
    'cookingMethod',
  );
  @override
  late final GeneratedColumn<String> cookingMethod = GeneratedColumn<String>(
    'cooking_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('plain'),
  );
  static const VerificationMeta _kcalPer100gMeta = const VerificationMeta(
    'kcalPer100g',
  );
  @override
  late final GeneratedColumn<double> kcalPer100g = GeneratedColumn<double>(
    'kcal_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinPer100gMeta = const VerificationMeta(
    'proteinPer100g',
  );
  @override
  late final GeneratedColumn<double> proteinPer100g = GeneratedColumn<double>(
    'protein_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbsPer100gMeta = const VerificationMeta(
    'carbsPer100g',
  );
  @override
  late final GeneratedColumn<double> carbsPer100g = GeneratedColumn<double>(
    'carbs_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatPer100gMeta = const VerificationMeta(
    'fatPer100g',
  );
  @override
  late final GeneratedColumn<double> fatPer100g = GeneratedColumn<double>(
    'fat_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fiberPer100gMeta = const VerificationMeta(
    'fiberPer100g',
  );
  @override
  late final GeneratedColumn<double> fiberPer100g = GeneratedColumn<double>(
    'fiber_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sodiumMgPer100gMeta = const VerificationMeta(
    'sodiumMgPer100g',
  );
  @override
  late final GeneratedColumn<double> sodiumMgPer100g = GeneratedColumn<double>(
    'sodium_mg_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _householdMeasuresJsonMeta =
      const VerificationMeta('householdMeasuresJson');
  @override
  late final GeneratedColumn<String> householdMeasuresJson =
      GeneratedColumn<String>(
        'household_measures_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    source,
    externalId,
    barcode,
    name,
    cookingMethod,
    kcalPer100g,
    proteinPer100g,
    carbsPer100g,
    fatPer100g,
    fiberPer100g,
    sodiumMgPer100g,
    householdMeasuresJson,
    isFavorite,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foods_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('external_id')) {
      context.handle(
        _externalIdMeta,
        externalId.isAcceptableOrUnknown(data['external_id']!, _externalIdMeta),
      );
    }
    if (data.containsKey('barcode')) {
      context.handle(
        _barcodeMeta,
        barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('cooking_method')) {
      context.handle(
        _cookingMethodMeta,
        cookingMethod.isAcceptableOrUnknown(
          data['cooking_method']!,
          _cookingMethodMeta,
        ),
      );
    }
    if (data.containsKey('kcal_per100g')) {
      context.handle(
        _kcalPer100gMeta,
        kcalPer100g.isAcceptableOrUnknown(
          data['kcal_per100g']!,
          _kcalPer100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kcalPer100gMeta);
    }
    if (data.containsKey('protein_per100g')) {
      context.handle(
        _proteinPer100gMeta,
        proteinPer100g.isAcceptableOrUnknown(
          data['protein_per100g']!,
          _proteinPer100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proteinPer100gMeta);
    }
    if (data.containsKey('carbs_per100g')) {
      context.handle(
        _carbsPer100gMeta,
        carbsPer100g.isAcceptableOrUnknown(
          data['carbs_per100g']!,
          _carbsPer100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carbsPer100gMeta);
    }
    if (data.containsKey('fat_per100g')) {
      context.handle(
        _fatPer100gMeta,
        fatPer100g.isAcceptableOrUnknown(data['fat_per100g']!, _fatPer100gMeta),
      );
    } else if (isInserting) {
      context.missing(_fatPer100gMeta);
    }
    if (data.containsKey('fiber_per100g')) {
      context.handle(
        _fiberPer100gMeta,
        fiberPer100g.isAcceptableOrUnknown(
          data['fiber_per100g']!,
          _fiberPer100gMeta,
        ),
      );
    }
    if (data.containsKey('sodium_mg_per100g')) {
      context.handle(
        _sodiumMgPer100gMeta,
        sodiumMgPer100g.isAcceptableOrUnknown(
          data['sodium_mg_per100g']!,
          _sodiumMgPer100gMeta,
        ),
      );
    }
    if (data.containsKey('household_measures_json')) {
      context.handle(
        _householdMeasuresJsonMeta,
        householdMeasuresJson.isAcceptableOrUnknown(
          data['household_measures_json']!,
          _householdMeasuresJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      externalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_id'],
      ),
      barcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}barcode'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      cookingMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cooking_method'],
      )!,
      kcalPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal_per100g'],
      )!,
      proteinPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_per100g'],
      )!,
      carbsPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_per100g'],
      )!,
      fatPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_per100g'],
      )!,
      fiberPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber_per100g'],
      )!,
      sodiumMgPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sodium_mg_per100g'],
      )!,
      householdMeasuresJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}household_measures_json'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $FoodsTableTable createAlias(String alias) {
    return $FoodsTableTable(attachedDatabase, alias);
  }
}

class FoodsTableData extends DataClass implements Insertable<FoodsTableData> {
  final String id;
  final String source;
  final String? externalId;
  final String? barcode;
  final String name;
  final String cookingMethod;
  final double kcalPer100g;
  final double proteinPer100g;
  final double carbsPer100g;
  final double fatPer100g;
  final double fiberPer100g;
  final double sodiumMgPer100g;
  final String householdMeasuresJson;
  final bool isFavorite;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const FoodsTableData({
    required this.id,
    required this.source,
    this.externalId,
    this.barcode,
    required this.name,
    required this.cookingMethod,
    required this.kcalPer100g,
    required this.proteinPer100g,
    required this.carbsPer100g,
    required this.fatPer100g,
    required this.fiberPer100g,
    required this.sodiumMgPer100g,
    required this.householdMeasuresJson,
    required this.isFavorite,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || externalId != null) {
      map['external_id'] = Variable<String>(externalId);
    }
    if (!nullToAbsent || barcode != null) {
      map['barcode'] = Variable<String>(barcode);
    }
    map['name'] = Variable<String>(name);
    map['cooking_method'] = Variable<String>(cookingMethod);
    map['kcal_per100g'] = Variable<double>(kcalPer100g);
    map['protein_per100g'] = Variable<double>(proteinPer100g);
    map['carbs_per100g'] = Variable<double>(carbsPer100g);
    map['fat_per100g'] = Variable<double>(fatPer100g);
    map['fiber_per100g'] = Variable<double>(fiberPer100g);
    map['sodium_mg_per100g'] = Variable<double>(sodiumMgPer100g);
    map['household_measures_json'] = Variable<String>(householdMeasuresJson);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  FoodsTableCompanion toCompanion(bool nullToAbsent) {
    return FoodsTableCompanion(
      id: Value(id),
      source: Value(source),
      externalId: externalId == null && nullToAbsent
          ? const Value.absent()
          : Value(externalId),
      barcode: barcode == null && nullToAbsent
          ? const Value.absent()
          : Value(barcode),
      name: Value(name),
      cookingMethod: Value(cookingMethod),
      kcalPer100g: Value(kcalPer100g),
      proteinPer100g: Value(proteinPer100g),
      carbsPer100g: Value(carbsPer100g),
      fatPer100g: Value(fatPer100g),
      fiberPer100g: Value(fiberPer100g),
      sodiumMgPer100g: Value(sodiumMgPer100g),
      householdMeasuresJson: Value(householdMeasuresJson),
      isFavorite: Value(isFavorite),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory FoodsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodsTableData(
      id: serializer.fromJson<String>(json['id']),
      source: serializer.fromJson<String>(json['source']),
      externalId: serializer.fromJson<String?>(json['externalId']),
      barcode: serializer.fromJson<String?>(json['barcode']),
      name: serializer.fromJson<String>(json['name']),
      cookingMethod: serializer.fromJson<String>(json['cookingMethod']),
      kcalPer100g: serializer.fromJson<double>(json['kcalPer100g']),
      proteinPer100g: serializer.fromJson<double>(json['proteinPer100g']),
      carbsPer100g: serializer.fromJson<double>(json['carbsPer100g']),
      fatPer100g: serializer.fromJson<double>(json['fatPer100g']),
      fiberPer100g: serializer.fromJson<double>(json['fiberPer100g']),
      sodiumMgPer100g: serializer.fromJson<double>(json['sodiumMgPer100g']),
      householdMeasuresJson: serializer.fromJson<String>(
        json['householdMeasuresJson'],
      ),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'source': serializer.toJson<String>(source),
      'externalId': serializer.toJson<String?>(externalId),
      'barcode': serializer.toJson<String?>(barcode),
      'name': serializer.toJson<String>(name),
      'cookingMethod': serializer.toJson<String>(cookingMethod),
      'kcalPer100g': serializer.toJson<double>(kcalPer100g),
      'proteinPer100g': serializer.toJson<double>(proteinPer100g),
      'carbsPer100g': serializer.toJson<double>(carbsPer100g),
      'fatPer100g': serializer.toJson<double>(fatPer100g),
      'fiberPer100g': serializer.toJson<double>(fiberPer100g),
      'sodiumMgPer100g': serializer.toJson<double>(sodiumMgPer100g),
      'householdMeasuresJson': serializer.toJson<String>(householdMeasuresJson),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  FoodsTableData copyWith({
    String? id,
    String? source,
    Value<String?> externalId = const Value.absent(),
    Value<String?> barcode = const Value.absent(),
    String? name,
    String? cookingMethod,
    double? kcalPer100g,
    double? proteinPer100g,
    double? carbsPer100g,
    double? fatPer100g,
    double? fiberPer100g,
    double? sodiumMgPer100g,
    String? householdMeasuresJson,
    bool? isFavorite,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => FoodsTableData(
    id: id ?? this.id,
    source: source ?? this.source,
    externalId: externalId.present ? externalId.value : this.externalId,
    barcode: barcode.present ? barcode.value : this.barcode,
    name: name ?? this.name,
    cookingMethod: cookingMethod ?? this.cookingMethod,
    kcalPer100g: kcalPer100g ?? this.kcalPer100g,
    proteinPer100g: proteinPer100g ?? this.proteinPer100g,
    carbsPer100g: carbsPer100g ?? this.carbsPer100g,
    fatPer100g: fatPer100g ?? this.fatPer100g,
    fiberPer100g: fiberPer100g ?? this.fiberPer100g,
    sodiumMgPer100g: sodiumMgPer100g ?? this.sodiumMgPer100g,
    householdMeasuresJson: householdMeasuresJson ?? this.householdMeasuresJson,
    isFavorite: isFavorite ?? this.isFavorite,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  FoodsTableData copyWithCompanion(FoodsTableCompanion data) {
    return FoodsTableData(
      id: data.id.present ? data.id.value : this.id,
      source: data.source.present ? data.source.value : this.source,
      externalId: data.externalId.present
          ? data.externalId.value
          : this.externalId,
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      name: data.name.present ? data.name.value : this.name,
      cookingMethod: data.cookingMethod.present
          ? data.cookingMethod.value
          : this.cookingMethod,
      kcalPer100g: data.kcalPer100g.present
          ? data.kcalPer100g.value
          : this.kcalPer100g,
      proteinPer100g: data.proteinPer100g.present
          ? data.proteinPer100g.value
          : this.proteinPer100g,
      carbsPer100g: data.carbsPer100g.present
          ? data.carbsPer100g.value
          : this.carbsPer100g,
      fatPer100g: data.fatPer100g.present
          ? data.fatPer100g.value
          : this.fatPer100g,
      fiberPer100g: data.fiberPer100g.present
          ? data.fiberPer100g.value
          : this.fiberPer100g,
      sodiumMgPer100g: data.sodiumMgPer100g.present
          ? data.sodiumMgPer100g.value
          : this.sodiumMgPer100g,
      householdMeasuresJson: data.householdMeasuresJson.present
          ? data.householdMeasuresJson.value
          : this.householdMeasuresJson,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodsTableData(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('externalId: $externalId, ')
          ..write('barcode: $barcode, ')
          ..write('name: $name, ')
          ..write('cookingMethod: $cookingMethod, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('carbsPer100g: $carbsPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('fiberPer100g: $fiberPer100g, ')
          ..write('sodiumMgPer100g: $sodiumMgPer100g, ')
          ..write('householdMeasuresJson: $householdMeasuresJson, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    source,
    externalId,
    barcode,
    name,
    cookingMethod,
    kcalPer100g,
    proteinPer100g,
    carbsPer100g,
    fatPer100g,
    fiberPer100g,
    sodiumMgPer100g,
    householdMeasuresJson,
    isFavorite,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodsTableData &&
          other.id == this.id &&
          other.source == this.source &&
          other.externalId == this.externalId &&
          other.barcode == this.barcode &&
          other.name == this.name &&
          other.cookingMethod == this.cookingMethod &&
          other.kcalPer100g == this.kcalPer100g &&
          other.proteinPer100g == this.proteinPer100g &&
          other.carbsPer100g == this.carbsPer100g &&
          other.fatPer100g == this.fatPer100g &&
          other.fiberPer100g == this.fiberPer100g &&
          other.sodiumMgPer100g == this.sodiumMgPer100g &&
          other.householdMeasuresJson == this.householdMeasuresJson &&
          other.isFavorite == this.isFavorite &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class FoodsTableCompanion extends UpdateCompanion<FoodsTableData> {
  final Value<String> id;
  final Value<String> source;
  final Value<String?> externalId;
  final Value<String?> barcode;
  final Value<String> name;
  final Value<String> cookingMethod;
  final Value<double> kcalPer100g;
  final Value<double> proteinPer100g;
  final Value<double> carbsPer100g;
  final Value<double> fatPer100g;
  final Value<double> fiberPer100g;
  final Value<double> sodiumMgPer100g;
  final Value<String> householdMeasuresJson;
  final Value<bool> isFavorite;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const FoodsTableCompanion({
    this.id = const Value.absent(),
    this.source = const Value.absent(),
    this.externalId = const Value.absent(),
    this.barcode = const Value.absent(),
    this.name = const Value.absent(),
    this.cookingMethod = const Value.absent(),
    this.kcalPer100g = const Value.absent(),
    this.proteinPer100g = const Value.absent(),
    this.carbsPer100g = const Value.absent(),
    this.fatPer100g = const Value.absent(),
    this.fiberPer100g = const Value.absent(),
    this.sodiumMgPer100g = const Value.absent(),
    this.householdMeasuresJson = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodsTableCompanion.insert({
    required String id,
    required String source,
    this.externalId = const Value.absent(),
    this.barcode = const Value.absent(),
    required String name,
    this.cookingMethod = const Value.absent(),
    required double kcalPer100g,
    required double proteinPer100g,
    required double carbsPer100g,
    required double fatPer100g,
    this.fiberPer100g = const Value.absent(),
    this.sodiumMgPer100g = const Value.absent(),
    this.householdMeasuresJson = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       source = Value(source),
       name = Value(name),
       kcalPer100g = Value(kcalPer100g),
       proteinPer100g = Value(proteinPer100g),
       carbsPer100g = Value(carbsPer100g),
       fatPer100g = Value(fatPer100g);
  static Insertable<FoodsTableData> custom({
    Expression<String>? id,
    Expression<String>? source,
    Expression<String>? externalId,
    Expression<String>? barcode,
    Expression<String>? name,
    Expression<String>? cookingMethod,
    Expression<double>? kcalPer100g,
    Expression<double>? proteinPer100g,
    Expression<double>? carbsPer100g,
    Expression<double>? fatPer100g,
    Expression<double>? fiberPer100g,
    Expression<double>? sodiumMgPer100g,
    Expression<String>? householdMeasuresJson,
    Expression<bool>? isFavorite,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (source != null) 'source': source,
      if (externalId != null) 'external_id': externalId,
      if (barcode != null) 'barcode': barcode,
      if (name != null) 'name': name,
      if (cookingMethod != null) 'cooking_method': cookingMethod,
      if (kcalPer100g != null) 'kcal_per100g': kcalPer100g,
      if (proteinPer100g != null) 'protein_per100g': proteinPer100g,
      if (carbsPer100g != null) 'carbs_per100g': carbsPer100g,
      if (fatPer100g != null) 'fat_per100g': fatPer100g,
      if (fiberPer100g != null) 'fiber_per100g': fiberPer100g,
      if (sodiumMgPer100g != null) 'sodium_mg_per100g': sodiumMgPer100g,
      if (householdMeasuresJson != null)
        'household_measures_json': householdMeasuresJson,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? source,
    Value<String?>? externalId,
    Value<String?>? barcode,
    Value<String>? name,
    Value<String>? cookingMethod,
    Value<double>? kcalPer100g,
    Value<double>? proteinPer100g,
    Value<double>? carbsPer100g,
    Value<double>? fatPer100g,
    Value<double>? fiberPer100g,
    Value<double>? sodiumMgPer100g,
    Value<String>? householdMeasuresJson,
    Value<bool>? isFavorite,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return FoodsTableCompanion(
      id: id ?? this.id,
      source: source ?? this.source,
      externalId: externalId ?? this.externalId,
      barcode: barcode ?? this.barcode,
      name: name ?? this.name,
      cookingMethod: cookingMethod ?? this.cookingMethod,
      kcalPer100g: kcalPer100g ?? this.kcalPer100g,
      proteinPer100g: proteinPer100g ?? this.proteinPer100g,
      carbsPer100g: carbsPer100g ?? this.carbsPer100g,
      fatPer100g: fatPer100g ?? this.fatPer100g,
      fiberPer100g: fiberPer100g ?? this.fiberPer100g,
      sodiumMgPer100g: sodiumMgPer100g ?? this.sodiumMgPer100g,
      householdMeasuresJson:
          householdMeasuresJson ?? this.householdMeasuresJson,
      isFavorite: isFavorite ?? this.isFavorite,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (externalId.present) {
      map['external_id'] = Variable<String>(externalId.value);
    }
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (cookingMethod.present) {
      map['cooking_method'] = Variable<String>(cookingMethod.value);
    }
    if (kcalPer100g.present) {
      map['kcal_per100g'] = Variable<double>(kcalPer100g.value);
    }
    if (proteinPer100g.present) {
      map['protein_per100g'] = Variable<double>(proteinPer100g.value);
    }
    if (carbsPer100g.present) {
      map['carbs_per100g'] = Variable<double>(carbsPer100g.value);
    }
    if (fatPer100g.present) {
      map['fat_per100g'] = Variable<double>(fatPer100g.value);
    }
    if (fiberPer100g.present) {
      map['fiber_per100g'] = Variable<double>(fiberPer100g.value);
    }
    if (sodiumMgPer100g.present) {
      map['sodium_mg_per100g'] = Variable<double>(sodiumMgPer100g.value);
    }
    if (householdMeasuresJson.present) {
      map['household_measures_json'] = Variable<String>(
        householdMeasuresJson.value,
      );
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodsTableCompanion(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('externalId: $externalId, ')
          ..write('barcode: $barcode, ')
          ..write('name: $name, ')
          ..write('cookingMethod: $cookingMethod, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('carbsPer100g: $carbsPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('fiberPer100g: $fiberPer100g, ')
          ..write('sodiumMgPer100g: $sodiumMgPer100g, ')
          ..write('householdMeasuresJson: $householdMeasuresJson, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomFoodsTableTable extends CustomFoodsTable
    with TableInfo<$CustomFoodsTableTable, CustomFoodsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomFoodsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cookingMethodMeta = const VerificationMeta(
    'cookingMethod',
  );
  @override
  late final GeneratedColumn<String> cookingMethod = GeneratedColumn<String>(
    'cooking_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('plain'),
  );
  static const VerificationMeta _kcalPer100gMeta = const VerificationMeta(
    'kcalPer100g',
  );
  @override
  late final GeneratedColumn<double> kcalPer100g = GeneratedColumn<double>(
    'kcal_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinPer100gMeta = const VerificationMeta(
    'proteinPer100g',
  );
  @override
  late final GeneratedColumn<double> proteinPer100g = GeneratedColumn<double>(
    'protein_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _carbsPer100gMeta = const VerificationMeta(
    'carbsPer100g',
  );
  @override
  late final GeneratedColumn<double> carbsPer100g = GeneratedColumn<double>(
    'carbs_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fatPer100gMeta = const VerificationMeta(
    'fatPer100g',
  );
  @override
  late final GeneratedColumn<double> fatPer100g = GeneratedColumn<double>(
    'fat_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fiberPer100gMeta = const VerificationMeta(
    'fiberPer100g',
  );
  @override
  late final GeneratedColumn<double> fiberPer100g = GeneratedColumn<double>(
    'fiber_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sodiumMgPer100gMeta = const VerificationMeta(
    'sodiumMgPer100g',
  );
  @override
  late final GeneratedColumn<double> sodiumMgPer100g = GeneratedColumn<double>(
    'sodium_mg_per100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _servingGramsMeta = const VerificationMeta(
    'servingGrams',
  );
  @override
  late final GeneratedColumn<double> servingGrams = GeneratedColumn<double>(
    'serving_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _servingLabelMeta = const VerificationMeta(
    'servingLabel',
  );
  @override
  late final GeneratedColumn<String> servingLabel = GeneratedColumn<String>(
    'serving_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('1 serving'),
  );
  static const VerificationMeta _isRecipeMeta = const VerificationMeta(
    'isRecipe',
  );
  @override
  late final GeneratedColumn<bool> isRecipe = GeneratedColumn<bool>(
    'is_recipe',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_recipe" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ingredientsJsonMeta = const VerificationMeta(
    'ingredientsJson',
  );
  @override
  late final GeneratedColumn<String> ingredientsJson = GeneratedColumn<String>(
    'ingredients_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    cookingMethod,
    kcalPer100g,
    proteinPer100g,
    carbsPer100g,
    fatPer100g,
    fiberPer100g,
    sodiumMgPer100g,
    servingGrams,
    servingLabel,
    isRecipe,
    ingredientsJson,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_foods_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomFoodsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('cooking_method')) {
      context.handle(
        _cookingMethodMeta,
        cookingMethod.isAcceptableOrUnknown(
          data['cooking_method']!,
          _cookingMethodMeta,
        ),
      );
    }
    if (data.containsKey('kcal_per100g')) {
      context.handle(
        _kcalPer100gMeta,
        kcalPer100g.isAcceptableOrUnknown(
          data['kcal_per100g']!,
          _kcalPer100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kcalPer100gMeta);
    }
    if (data.containsKey('protein_per100g')) {
      context.handle(
        _proteinPer100gMeta,
        proteinPer100g.isAcceptableOrUnknown(
          data['protein_per100g']!,
          _proteinPer100gMeta,
        ),
      );
    }
    if (data.containsKey('carbs_per100g')) {
      context.handle(
        _carbsPer100gMeta,
        carbsPer100g.isAcceptableOrUnknown(
          data['carbs_per100g']!,
          _carbsPer100gMeta,
        ),
      );
    }
    if (data.containsKey('fat_per100g')) {
      context.handle(
        _fatPer100gMeta,
        fatPer100g.isAcceptableOrUnknown(data['fat_per100g']!, _fatPer100gMeta),
      );
    }
    if (data.containsKey('fiber_per100g')) {
      context.handle(
        _fiberPer100gMeta,
        fiberPer100g.isAcceptableOrUnknown(
          data['fiber_per100g']!,
          _fiberPer100gMeta,
        ),
      );
    }
    if (data.containsKey('sodium_mg_per100g')) {
      context.handle(
        _sodiumMgPer100gMeta,
        sodiumMgPer100g.isAcceptableOrUnknown(
          data['sodium_mg_per100g']!,
          _sodiumMgPer100gMeta,
        ),
      );
    }
    if (data.containsKey('serving_grams')) {
      context.handle(
        _servingGramsMeta,
        servingGrams.isAcceptableOrUnknown(
          data['serving_grams']!,
          _servingGramsMeta,
        ),
      );
    }
    if (data.containsKey('serving_label')) {
      context.handle(
        _servingLabelMeta,
        servingLabel.isAcceptableOrUnknown(
          data['serving_label']!,
          _servingLabelMeta,
        ),
      );
    }
    if (data.containsKey('is_recipe')) {
      context.handle(
        _isRecipeMeta,
        isRecipe.isAcceptableOrUnknown(data['is_recipe']!, _isRecipeMeta),
      );
    }
    if (data.containsKey('ingredients_json')) {
      context.handle(
        _ingredientsJsonMeta,
        ingredientsJson.isAcceptableOrUnknown(
          data['ingredients_json']!,
          _ingredientsJsonMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomFoodsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomFoodsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      cookingMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cooking_method'],
      )!,
      kcalPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal_per100g'],
      )!,
      proteinPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_per100g'],
      )!,
      carbsPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_per100g'],
      )!,
      fatPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_per100g'],
      )!,
      fiberPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber_per100g'],
      )!,
      sodiumMgPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sodium_mg_per100g'],
      )!,
      servingGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}serving_grams'],
      )!,
      servingLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serving_label'],
      )!,
      isRecipe: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_recipe'],
      )!,
      ingredientsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredients_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $CustomFoodsTableTable createAlias(String alias) {
    return $CustomFoodsTableTable(attachedDatabase, alias);
  }
}

class CustomFoodsTableData extends DataClass
    implements Insertable<CustomFoodsTableData> {
  final String id;
  final String userId;
  final String name;
  final String cookingMethod;
  final double kcalPer100g;
  final double proteinPer100g;
  final double carbsPer100g;
  final double fatPer100g;
  final double fiberPer100g;
  final double sodiumMgPer100g;
  final double servingGrams;
  final String servingLabel;
  final bool isRecipe;
  final String ingredientsJson;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const CustomFoodsTableData({
    required this.id,
    required this.userId,
    required this.name,
    required this.cookingMethod,
    required this.kcalPer100g,
    required this.proteinPer100g,
    required this.carbsPer100g,
    required this.fatPer100g,
    required this.fiberPer100g,
    required this.sodiumMgPer100g,
    required this.servingGrams,
    required this.servingLabel,
    required this.isRecipe,
    required this.ingredientsJson,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    map['cooking_method'] = Variable<String>(cookingMethod);
    map['kcal_per100g'] = Variable<double>(kcalPer100g);
    map['protein_per100g'] = Variable<double>(proteinPer100g);
    map['carbs_per100g'] = Variable<double>(carbsPer100g);
    map['fat_per100g'] = Variable<double>(fatPer100g);
    map['fiber_per100g'] = Variable<double>(fiberPer100g);
    map['sodium_mg_per100g'] = Variable<double>(sodiumMgPer100g);
    map['serving_grams'] = Variable<double>(servingGrams);
    map['serving_label'] = Variable<String>(servingLabel);
    map['is_recipe'] = Variable<bool>(isRecipe);
    map['ingredients_json'] = Variable<String>(ingredientsJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  CustomFoodsTableCompanion toCompanion(bool nullToAbsent) {
    return CustomFoodsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      name: Value(name),
      cookingMethod: Value(cookingMethod),
      kcalPer100g: Value(kcalPer100g),
      proteinPer100g: Value(proteinPer100g),
      carbsPer100g: Value(carbsPer100g),
      fatPer100g: Value(fatPer100g),
      fiberPer100g: Value(fiberPer100g),
      sodiumMgPer100g: Value(sodiumMgPer100g),
      servingGrams: Value(servingGrams),
      servingLabel: Value(servingLabel),
      isRecipe: Value(isRecipe),
      ingredientsJson: Value(ingredientsJson),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory CustomFoodsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomFoodsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      cookingMethod: serializer.fromJson<String>(json['cookingMethod']),
      kcalPer100g: serializer.fromJson<double>(json['kcalPer100g']),
      proteinPer100g: serializer.fromJson<double>(json['proteinPer100g']),
      carbsPer100g: serializer.fromJson<double>(json['carbsPer100g']),
      fatPer100g: serializer.fromJson<double>(json['fatPer100g']),
      fiberPer100g: serializer.fromJson<double>(json['fiberPer100g']),
      sodiumMgPer100g: serializer.fromJson<double>(json['sodiumMgPer100g']),
      servingGrams: serializer.fromJson<double>(json['servingGrams']),
      servingLabel: serializer.fromJson<String>(json['servingLabel']),
      isRecipe: serializer.fromJson<bool>(json['isRecipe']),
      ingredientsJson: serializer.fromJson<String>(json['ingredientsJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'cookingMethod': serializer.toJson<String>(cookingMethod),
      'kcalPer100g': serializer.toJson<double>(kcalPer100g),
      'proteinPer100g': serializer.toJson<double>(proteinPer100g),
      'carbsPer100g': serializer.toJson<double>(carbsPer100g),
      'fatPer100g': serializer.toJson<double>(fatPer100g),
      'fiberPer100g': serializer.toJson<double>(fiberPer100g),
      'sodiumMgPer100g': serializer.toJson<double>(sodiumMgPer100g),
      'servingGrams': serializer.toJson<double>(servingGrams),
      'servingLabel': serializer.toJson<String>(servingLabel),
      'isRecipe': serializer.toJson<bool>(isRecipe),
      'ingredientsJson': serializer.toJson<String>(ingredientsJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  CustomFoodsTableData copyWith({
    String? id,
    String? userId,
    String? name,
    String? cookingMethod,
    double? kcalPer100g,
    double? proteinPer100g,
    double? carbsPer100g,
    double? fatPer100g,
    double? fiberPer100g,
    double? sodiumMgPer100g,
    double? servingGrams,
    String? servingLabel,
    bool? isRecipe,
    String? ingredientsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => CustomFoodsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    cookingMethod: cookingMethod ?? this.cookingMethod,
    kcalPer100g: kcalPer100g ?? this.kcalPer100g,
    proteinPer100g: proteinPer100g ?? this.proteinPer100g,
    carbsPer100g: carbsPer100g ?? this.carbsPer100g,
    fatPer100g: fatPer100g ?? this.fatPer100g,
    fiberPer100g: fiberPer100g ?? this.fiberPer100g,
    sodiumMgPer100g: sodiumMgPer100g ?? this.sodiumMgPer100g,
    servingGrams: servingGrams ?? this.servingGrams,
    servingLabel: servingLabel ?? this.servingLabel,
    isRecipe: isRecipe ?? this.isRecipe,
    ingredientsJson: ingredientsJson ?? this.ingredientsJson,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  CustomFoodsTableData copyWithCompanion(CustomFoodsTableCompanion data) {
    return CustomFoodsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      cookingMethod: data.cookingMethod.present
          ? data.cookingMethod.value
          : this.cookingMethod,
      kcalPer100g: data.kcalPer100g.present
          ? data.kcalPer100g.value
          : this.kcalPer100g,
      proteinPer100g: data.proteinPer100g.present
          ? data.proteinPer100g.value
          : this.proteinPer100g,
      carbsPer100g: data.carbsPer100g.present
          ? data.carbsPer100g.value
          : this.carbsPer100g,
      fatPer100g: data.fatPer100g.present
          ? data.fatPer100g.value
          : this.fatPer100g,
      fiberPer100g: data.fiberPer100g.present
          ? data.fiberPer100g.value
          : this.fiberPer100g,
      sodiumMgPer100g: data.sodiumMgPer100g.present
          ? data.sodiumMgPer100g.value
          : this.sodiumMgPer100g,
      servingGrams: data.servingGrams.present
          ? data.servingGrams.value
          : this.servingGrams,
      servingLabel: data.servingLabel.present
          ? data.servingLabel.value
          : this.servingLabel,
      isRecipe: data.isRecipe.present ? data.isRecipe.value : this.isRecipe,
      ingredientsJson: data.ingredientsJson.present
          ? data.ingredientsJson.value
          : this.ingredientsJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomFoodsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('cookingMethod: $cookingMethod, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('carbsPer100g: $carbsPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('fiberPer100g: $fiberPer100g, ')
          ..write('sodiumMgPer100g: $sodiumMgPer100g, ')
          ..write('servingGrams: $servingGrams, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('isRecipe: $isRecipe, ')
          ..write('ingredientsJson: $ingredientsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    name,
    cookingMethod,
    kcalPer100g,
    proteinPer100g,
    carbsPer100g,
    fatPer100g,
    fiberPer100g,
    sodiumMgPer100g,
    servingGrams,
    servingLabel,
    isRecipe,
    ingredientsJson,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomFoodsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.cookingMethod == this.cookingMethod &&
          other.kcalPer100g == this.kcalPer100g &&
          other.proteinPer100g == this.proteinPer100g &&
          other.carbsPer100g == this.carbsPer100g &&
          other.fatPer100g == this.fatPer100g &&
          other.fiberPer100g == this.fiberPer100g &&
          other.sodiumMgPer100g == this.sodiumMgPer100g &&
          other.servingGrams == this.servingGrams &&
          other.servingLabel == this.servingLabel &&
          other.isRecipe == this.isRecipe &&
          other.ingredientsJson == this.ingredientsJson &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class CustomFoodsTableCompanion extends UpdateCompanion<CustomFoodsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> name;
  final Value<String> cookingMethod;
  final Value<double> kcalPer100g;
  final Value<double> proteinPer100g;
  final Value<double> carbsPer100g;
  final Value<double> fatPer100g;
  final Value<double> fiberPer100g;
  final Value<double> sodiumMgPer100g;
  final Value<double> servingGrams;
  final Value<String> servingLabel;
  final Value<bool> isRecipe;
  final Value<String> ingredientsJson;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const CustomFoodsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.cookingMethod = const Value.absent(),
    this.kcalPer100g = const Value.absent(),
    this.proteinPer100g = const Value.absent(),
    this.carbsPer100g = const Value.absent(),
    this.fatPer100g = const Value.absent(),
    this.fiberPer100g = const Value.absent(),
    this.sodiumMgPer100g = const Value.absent(),
    this.servingGrams = const Value.absent(),
    this.servingLabel = const Value.absent(),
    this.isRecipe = const Value.absent(),
    this.ingredientsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomFoodsTableCompanion.insert({
    required String id,
    required String userId,
    required String name,
    this.cookingMethod = const Value.absent(),
    required double kcalPer100g,
    this.proteinPer100g = const Value.absent(),
    this.carbsPer100g = const Value.absent(),
    this.fatPer100g = const Value.absent(),
    this.fiberPer100g = const Value.absent(),
    this.sodiumMgPer100g = const Value.absent(),
    this.servingGrams = const Value.absent(),
    this.servingLabel = const Value.absent(),
    this.isRecipe = const Value.absent(),
    this.ingredientsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       name = Value(name),
       kcalPer100g = Value(kcalPer100g);
  static Insertable<CustomFoodsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? cookingMethod,
    Expression<double>? kcalPer100g,
    Expression<double>? proteinPer100g,
    Expression<double>? carbsPer100g,
    Expression<double>? fatPer100g,
    Expression<double>? fiberPer100g,
    Expression<double>? sodiumMgPer100g,
    Expression<double>? servingGrams,
    Expression<String>? servingLabel,
    Expression<bool>? isRecipe,
    Expression<String>? ingredientsJson,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (cookingMethod != null) 'cooking_method': cookingMethod,
      if (kcalPer100g != null) 'kcal_per100g': kcalPer100g,
      if (proteinPer100g != null) 'protein_per100g': proteinPer100g,
      if (carbsPer100g != null) 'carbs_per100g': carbsPer100g,
      if (fatPer100g != null) 'fat_per100g': fatPer100g,
      if (fiberPer100g != null) 'fiber_per100g': fiberPer100g,
      if (sodiumMgPer100g != null) 'sodium_mg_per100g': sodiumMgPer100g,
      if (servingGrams != null) 'serving_grams': servingGrams,
      if (servingLabel != null) 'serving_label': servingLabel,
      if (isRecipe != null) 'is_recipe': isRecipe,
      if (ingredientsJson != null) 'ingredients_json': ingredientsJson,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomFoodsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? name,
    Value<String>? cookingMethod,
    Value<double>? kcalPer100g,
    Value<double>? proteinPer100g,
    Value<double>? carbsPer100g,
    Value<double>? fatPer100g,
    Value<double>? fiberPer100g,
    Value<double>? sodiumMgPer100g,
    Value<double>? servingGrams,
    Value<String>? servingLabel,
    Value<bool>? isRecipe,
    Value<String>? ingredientsJson,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return CustomFoodsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      cookingMethod: cookingMethod ?? this.cookingMethod,
      kcalPer100g: kcalPer100g ?? this.kcalPer100g,
      proteinPer100g: proteinPer100g ?? this.proteinPer100g,
      carbsPer100g: carbsPer100g ?? this.carbsPer100g,
      fatPer100g: fatPer100g ?? this.fatPer100g,
      fiberPer100g: fiberPer100g ?? this.fiberPer100g,
      sodiumMgPer100g: sodiumMgPer100g ?? this.sodiumMgPer100g,
      servingGrams: servingGrams ?? this.servingGrams,
      servingLabel: servingLabel ?? this.servingLabel,
      isRecipe: isRecipe ?? this.isRecipe,
      ingredientsJson: ingredientsJson ?? this.ingredientsJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (cookingMethod.present) {
      map['cooking_method'] = Variable<String>(cookingMethod.value);
    }
    if (kcalPer100g.present) {
      map['kcal_per100g'] = Variable<double>(kcalPer100g.value);
    }
    if (proteinPer100g.present) {
      map['protein_per100g'] = Variable<double>(proteinPer100g.value);
    }
    if (carbsPer100g.present) {
      map['carbs_per100g'] = Variable<double>(carbsPer100g.value);
    }
    if (fatPer100g.present) {
      map['fat_per100g'] = Variable<double>(fatPer100g.value);
    }
    if (fiberPer100g.present) {
      map['fiber_per100g'] = Variable<double>(fiberPer100g.value);
    }
    if (sodiumMgPer100g.present) {
      map['sodium_mg_per100g'] = Variable<double>(sodiumMgPer100g.value);
    }
    if (servingGrams.present) {
      map['serving_grams'] = Variable<double>(servingGrams.value);
    }
    if (servingLabel.present) {
      map['serving_label'] = Variable<String>(servingLabel.value);
    }
    if (isRecipe.present) {
      map['is_recipe'] = Variable<bool>(isRecipe.value);
    }
    if (ingredientsJson.present) {
      map['ingredients_json'] = Variable<String>(ingredientsJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomFoodsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('cookingMethod: $cookingMethod, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinPer100g: $proteinPer100g, ')
          ..write('carbsPer100g: $carbsPer100g, ')
          ..write('fatPer100g: $fatPer100g, ')
          ..write('fiberPer100g: $fiberPer100g, ')
          ..write('sodiumMgPer100g: $sodiumMgPer100g, ')
          ..write('servingGrams: $servingGrams, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('isRecipe: $isRecipe, ')
          ..write('ingredientsJson: $ingredientsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealLogsTableTable extends MealLogsTable
    with TableInfo<$MealLogsTableTable, MealLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealLogsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedOnMeta = const VerificationMeta(
    'loggedOn',
  );
  @override
  late final GeneratedColumn<String> loggedOn = GeneratedColumn<String>(
    'logged_on',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealTypeMeta = const VerificationMeta(
    'mealType',
  );
  @override
  late final GeneratedColumn<String> mealType = GeneratedColumn<String>(
    'meal_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPhotoEstimateMeta = const VerificationMeta(
    'isPhotoEstimate',
  );
  @override
  late final GeneratedColumn<bool> isPhotoEstimate = GeneratedColumn<bool>(
    'is_photo_estimate',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_photo_estimate" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    loggedOn,
    mealType,
    isPhotoEstimate,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_logs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealLogsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('logged_on')) {
      context.handle(
        _loggedOnMeta,
        loggedOn.isAcceptableOrUnknown(data['logged_on']!, _loggedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedOnMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('is_photo_estimate')) {
      context.handle(
        _isPhotoEstimateMeta,
        isPhotoEstimate.isAcceptableOrUnknown(
          data['is_photo_estimate']!,
          _isPhotoEstimateMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealLogsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealLogsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      loggedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logged_on'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      isPhotoEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_photo_estimate'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $MealLogsTableTable createAlias(String alias) {
    return $MealLogsTableTable(attachedDatabase, alias);
  }
}

class MealLogsTableData extends DataClass
    implements Insertable<MealLogsTableData> {
  final String id;
  final String userId;
  final String loggedOn;
  final String mealType;
  final bool isPhotoEstimate;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const MealLogsTableData({
    required this.id,
    required this.userId,
    required this.loggedOn,
    required this.mealType,
    required this.isPhotoEstimate,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['logged_on'] = Variable<String>(loggedOn);
    map['meal_type'] = Variable<String>(mealType);
    map['is_photo_estimate'] = Variable<bool>(isPhotoEstimate);
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  MealLogsTableCompanion toCompanion(bool nullToAbsent) {
    return MealLogsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      loggedOn: Value(loggedOn),
      mealType: Value(mealType),
      isPhotoEstimate: Value(isPhotoEstimate),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory MealLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      loggedOn: serializer.fromJson<String>(json['loggedOn']),
      mealType: serializer.fromJson<String>(json['mealType']),
      isPhotoEstimate: serializer.fromJson<bool>(json['isPhotoEstimate']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'loggedOn': serializer.toJson<String>(loggedOn),
      'mealType': serializer.toJson<String>(mealType),
      'isPhotoEstimate': serializer.toJson<bool>(isPhotoEstimate),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  MealLogsTableData copyWith({
    String? id,
    String? userId,
    String? loggedOn,
    String? mealType,
    bool? isPhotoEstimate,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => MealLogsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    loggedOn: loggedOn ?? this.loggedOn,
    mealType: mealType ?? this.mealType,
    isPhotoEstimate: isPhotoEstimate ?? this.isPhotoEstimate,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  MealLogsTableData copyWithCompanion(MealLogsTableCompanion data) {
    return MealLogsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      loggedOn: data.loggedOn.present ? data.loggedOn.value : this.loggedOn,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      isPhotoEstimate: data.isPhotoEstimate.present
          ? data.isPhotoEstimate.value
          : this.isPhotoEstimate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealLogsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('loggedOn: $loggedOn, ')
          ..write('mealType: $mealType, ')
          ..write('isPhotoEstimate: $isPhotoEstimate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    loggedOn,
    mealType,
    isPhotoEstimate,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealLogsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.loggedOn == this.loggedOn &&
          other.mealType == this.mealType &&
          other.isPhotoEstimate == this.isPhotoEstimate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class MealLogsTableCompanion extends UpdateCompanion<MealLogsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> loggedOn;
  final Value<String> mealType;
  final Value<bool> isPhotoEstimate;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const MealLogsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.loggedOn = const Value.absent(),
    this.mealType = const Value.absent(),
    this.isPhotoEstimate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealLogsTableCompanion.insert({
    required String id,
    required String userId,
    required String loggedOn,
    required String mealType,
    this.isPhotoEstimate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       loggedOn = Value(loggedOn),
       mealType = Value(mealType);
  static Insertable<MealLogsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? loggedOn,
    Expression<String>? mealType,
    Expression<bool>? isPhotoEstimate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (loggedOn != null) 'logged_on': loggedOn,
      if (mealType != null) 'meal_type': mealType,
      if (isPhotoEstimate != null) 'is_photo_estimate': isPhotoEstimate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealLogsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? loggedOn,
    Value<String>? mealType,
    Value<bool>? isPhotoEstimate,
    Value<String>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return MealLogsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      loggedOn: loggedOn ?? this.loggedOn,
      mealType: mealType ?? this.mealType,
      isPhotoEstimate: isPhotoEstimate ?? this.isPhotoEstimate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (loggedOn.present) {
      map['logged_on'] = Variable<String>(loggedOn.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (isPhotoEstimate.present) {
      map['is_photo_estimate'] = Variable<bool>(isPhotoEstimate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealLogsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('loggedOn: $loggedOn, ')
          ..write('mealType: $mealType, ')
          ..write('isPhotoEstimate: $isPhotoEstimate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealItemsTableTable extends MealItemsTable
    with TableInfo<$MealItemsTableTable, MealItemsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealItemsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealLogIdMeta = const VerificationMeta(
    'mealLogId',
  );
  @override
  late final GeneratedColumn<String> mealLogId = GeneratedColumn<String>(
    'meal_log_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customFoodIdMeta = const VerificationMeta(
    'customFoodId',
  );
  @override
  late final GeneratedColumn<String> customFoodId = GeneratedColumn<String>(
    'custom_food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _foodNameSnapshotMeta = const VerificationMeta(
    'foodNameSnapshot',
  );
  @override
  late final GeneratedColumn<String> foodNameSnapshot = GeneratedColumn<String>(
    'food_name_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinGMeta = const VerificationMeta(
    'proteinG',
  );
  @override
  late final GeneratedColumn<double> proteinG = GeneratedColumn<double>(
    'protein_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbsGMeta = const VerificationMeta('carbsG');
  @override
  late final GeneratedColumn<double> carbsG = GeneratedColumn<double>(
    'carbs_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatGMeta = const VerificationMeta('fatG');
  @override
  late final GeneratedColumn<double> fatG = GeneratedColumn<double>(
    'fat_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fiberGMeta = const VerificationMeta('fiberG');
  @override
  late final GeneratedColumn<double> fiberG = GeneratedColumn<double>(
    'fiber_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sodiumMgMeta = const VerificationMeta(
    'sodiumMg',
  );
  @override
  late final GeneratedColumn<double> sodiumMg = GeneratedColumn<double>(
    'sodium_mg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<String> confidence = GeneratedColumn<String>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isEstimateMeta = const VerificationMeta(
    'isEstimate',
  );
  @override
  late final GeneratedColumn<bool> isEstimate = GeneratedColumn<bool>(
    'is_estimate',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_estimate" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    mealLogId,
    foodId,
    customFoodId,
    foodNameSnapshot,
    grams,
    kcal,
    proteinG,
    carbsG,
    fatG,
    fiberG,
    sodiumMg,
    confidence,
    isEstimate,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_items_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealItemsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('meal_log_id')) {
      context.handle(
        _mealLogIdMeta,
        mealLogId.isAcceptableOrUnknown(data['meal_log_id']!, _mealLogIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealLogIdMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('custom_food_id')) {
      context.handle(
        _customFoodIdMeta,
        customFoodId.isAcceptableOrUnknown(
          data['custom_food_id']!,
          _customFoodIdMeta,
        ),
      );
    }
    if (data.containsKey('food_name_snapshot')) {
      context.handle(
        _foodNameSnapshotMeta,
        foodNameSnapshot.isAcceptableOrUnknown(
          data['food_name_snapshot']!,
          _foodNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_foodNameSnapshotMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('protein_g')) {
      context.handle(
        _proteinGMeta,
        proteinG.isAcceptableOrUnknown(data['protein_g']!, _proteinGMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinGMeta);
    }
    if (data.containsKey('carbs_g')) {
      context.handle(
        _carbsGMeta,
        carbsG.isAcceptableOrUnknown(data['carbs_g']!, _carbsGMeta),
      );
    } else if (isInserting) {
      context.missing(_carbsGMeta);
    }
    if (data.containsKey('fat_g')) {
      context.handle(
        _fatGMeta,
        fatG.isAcceptableOrUnknown(data['fat_g']!, _fatGMeta),
      );
    } else if (isInserting) {
      context.missing(_fatGMeta);
    }
    if (data.containsKey('fiber_g')) {
      context.handle(
        _fiberGMeta,
        fiberG.isAcceptableOrUnknown(data['fiber_g']!, _fiberGMeta),
      );
    }
    if (data.containsKey('sodium_mg')) {
      context.handle(
        _sodiumMgMeta,
        sodiumMg.isAcceptableOrUnknown(data['sodium_mg']!, _sodiumMgMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('is_estimate')) {
      context.handle(
        _isEstimateMeta,
        isEstimate.isAcceptableOrUnknown(data['is_estimate']!, _isEstimateMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealItemsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealItemsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      mealLogId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_log_id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      ),
      customFoodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_food_id'],
      ),
      foodNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_name_snapshot'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      )!,
      proteinG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_g'],
      )!,
      carbsG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_g'],
      )!,
      fatG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_g'],
      )!,
      fiberG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber_g'],
      )!,
      sodiumMg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sodium_mg'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence'],
      ),
      isEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_estimate'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $MealItemsTableTable createAlias(String alias) {
    return $MealItemsTableTable(attachedDatabase, alias);
  }
}

class MealItemsTableData extends DataClass
    implements Insertable<MealItemsTableData> {
  final String id;
  final String userId;
  final String mealLogId;
  final String? foodId;
  final String? customFoodId;
  final String foodNameSnapshot;
  final double grams;
  final double kcal;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final double fiberG;
  final double sodiumMg;
  final String? confidence;
  final bool isEstimate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const MealItemsTableData({
    required this.id,
    required this.userId,
    required this.mealLogId,
    this.foodId,
    this.customFoodId,
    required this.foodNameSnapshot,
    required this.grams,
    required this.kcal,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.fiberG,
    required this.sodiumMg,
    this.confidence,
    required this.isEstimate,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['meal_log_id'] = Variable<String>(mealLogId);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<String>(foodId);
    }
    if (!nullToAbsent || customFoodId != null) {
      map['custom_food_id'] = Variable<String>(customFoodId);
    }
    map['food_name_snapshot'] = Variable<String>(foodNameSnapshot);
    map['grams'] = Variable<double>(grams);
    map['kcal'] = Variable<double>(kcal);
    map['protein_g'] = Variable<double>(proteinG);
    map['carbs_g'] = Variable<double>(carbsG);
    map['fat_g'] = Variable<double>(fatG);
    map['fiber_g'] = Variable<double>(fiberG);
    map['sodium_mg'] = Variable<double>(sodiumMg);
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<String>(confidence);
    }
    map['is_estimate'] = Variable<bool>(isEstimate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  MealItemsTableCompanion toCompanion(bool nullToAbsent) {
    return MealItemsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      mealLogId: Value(mealLogId),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      customFoodId: customFoodId == null && nullToAbsent
          ? const Value.absent()
          : Value(customFoodId),
      foodNameSnapshot: Value(foodNameSnapshot),
      grams: Value(grams),
      kcal: Value(kcal),
      proteinG: Value(proteinG),
      carbsG: Value(carbsG),
      fatG: Value(fatG),
      fiberG: Value(fiberG),
      sodiumMg: Value(sodiumMg),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      isEstimate: Value(isEstimate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory MealItemsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealItemsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      mealLogId: serializer.fromJson<String>(json['mealLogId']),
      foodId: serializer.fromJson<String?>(json['foodId']),
      customFoodId: serializer.fromJson<String?>(json['customFoodId']),
      foodNameSnapshot: serializer.fromJson<String>(json['foodNameSnapshot']),
      grams: serializer.fromJson<double>(json['grams']),
      kcal: serializer.fromJson<double>(json['kcal']),
      proteinG: serializer.fromJson<double>(json['proteinG']),
      carbsG: serializer.fromJson<double>(json['carbsG']),
      fatG: serializer.fromJson<double>(json['fatG']),
      fiberG: serializer.fromJson<double>(json['fiberG']),
      sodiumMg: serializer.fromJson<double>(json['sodiumMg']),
      confidence: serializer.fromJson<String?>(json['confidence']),
      isEstimate: serializer.fromJson<bool>(json['isEstimate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'mealLogId': serializer.toJson<String>(mealLogId),
      'foodId': serializer.toJson<String?>(foodId),
      'customFoodId': serializer.toJson<String?>(customFoodId),
      'foodNameSnapshot': serializer.toJson<String>(foodNameSnapshot),
      'grams': serializer.toJson<double>(grams),
      'kcal': serializer.toJson<double>(kcal),
      'proteinG': serializer.toJson<double>(proteinG),
      'carbsG': serializer.toJson<double>(carbsG),
      'fatG': serializer.toJson<double>(fatG),
      'fiberG': serializer.toJson<double>(fiberG),
      'sodiumMg': serializer.toJson<double>(sodiumMg),
      'confidence': serializer.toJson<String?>(confidence),
      'isEstimate': serializer.toJson<bool>(isEstimate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  MealItemsTableData copyWith({
    String? id,
    String? userId,
    String? mealLogId,
    Value<String?> foodId = const Value.absent(),
    Value<String?> customFoodId = const Value.absent(),
    String? foodNameSnapshot,
    double? grams,
    double? kcal,
    double? proteinG,
    double? carbsG,
    double? fatG,
    double? fiberG,
    double? sodiumMg,
    Value<String?> confidence = const Value.absent(),
    bool? isEstimate,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => MealItemsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    mealLogId: mealLogId ?? this.mealLogId,
    foodId: foodId.present ? foodId.value : this.foodId,
    customFoodId: customFoodId.present ? customFoodId.value : this.customFoodId,
    foodNameSnapshot: foodNameSnapshot ?? this.foodNameSnapshot,
    grams: grams ?? this.grams,
    kcal: kcal ?? this.kcal,
    proteinG: proteinG ?? this.proteinG,
    carbsG: carbsG ?? this.carbsG,
    fatG: fatG ?? this.fatG,
    fiberG: fiberG ?? this.fiberG,
    sodiumMg: sodiumMg ?? this.sodiumMg,
    confidence: confidence.present ? confidence.value : this.confidence,
    isEstimate: isEstimate ?? this.isEstimate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  MealItemsTableData copyWithCompanion(MealItemsTableCompanion data) {
    return MealItemsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      mealLogId: data.mealLogId.present ? data.mealLogId.value : this.mealLogId,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      customFoodId: data.customFoodId.present
          ? data.customFoodId.value
          : this.customFoodId,
      foodNameSnapshot: data.foodNameSnapshot.present
          ? data.foodNameSnapshot.value
          : this.foodNameSnapshot,
      grams: data.grams.present ? data.grams.value : this.grams,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinG: data.proteinG.present ? data.proteinG.value : this.proteinG,
      carbsG: data.carbsG.present ? data.carbsG.value : this.carbsG,
      fatG: data.fatG.present ? data.fatG.value : this.fatG,
      fiberG: data.fiberG.present ? data.fiberG.value : this.fiberG,
      sodiumMg: data.sodiumMg.present ? data.sodiumMg.value : this.sodiumMg,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      isEstimate: data.isEstimate.present
          ? data.isEstimate.value
          : this.isEstimate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealItemsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('mealLogId: $mealLogId, ')
          ..write('foodId: $foodId, ')
          ..write('customFoodId: $customFoodId, ')
          ..write('foodNameSnapshot: $foodNameSnapshot, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('fiberG: $fiberG, ')
          ..write('sodiumMg: $sodiumMg, ')
          ..write('confidence: $confidence, ')
          ..write('isEstimate: $isEstimate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    mealLogId,
    foodId,
    customFoodId,
    foodNameSnapshot,
    grams,
    kcal,
    proteinG,
    carbsG,
    fatG,
    fiberG,
    sodiumMg,
    confidence,
    isEstimate,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealItemsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.mealLogId == this.mealLogId &&
          other.foodId == this.foodId &&
          other.customFoodId == this.customFoodId &&
          other.foodNameSnapshot == this.foodNameSnapshot &&
          other.grams == this.grams &&
          other.kcal == this.kcal &&
          other.proteinG == this.proteinG &&
          other.carbsG == this.carbsG &&
          other.fatG == this.fatG &&
          other.fiberG == this.fiberG &&
          other.sodiumMg == this.sodiumMg &&
          other.confidence == this.confidence &&
          other.isEstimate == this.isEstimate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class MealItemsTableCompanion extends UpdateCompanion<MealItemsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> mealLogId;
  final Value<String?> foodId;
  final Value<String?> customFoodId;
  final Value<String> foodNameSnapshot;
  final Value<double> grams;
  final Value<double> kcal;
  final Value<double> proteinG;
  final Value<double> carbsG;
  final Value<double> fatG;
  final Value<double> fiberG;
  final Value<double> sodiumMg;
  final Value<String?> confidence;
  final Value<bool> isEstimate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const MealItemsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.mealLogId = const Value.absent(),
    this.foodId = const Value.absent(),
    this.customFoodId = const Value.absent(),
    this.foodNameSnapshot = const Value.absent(),
    this.grams = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.carbsG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.fiberG = const Value.absent(),
    this.sodiumMg = const Value.absent(),
    this.confidence = const Value.absent(),
    this.isEstimate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealItemsTableCompanion.insert({
    required String id,
    required String userId,
    required String mealLogId,
    this.foodId = const Value.absent(),
    this.customFoodId = const Value.absent(),
    required String foodNameSnapshot,
    required double grams,
    required double kcal,
    required double proteinG,
    required double carbsG,
    required double fatG,
    this.fiberG = const Value.absent(),
    this.sodiumMg = const Value.absent(),
    this.confidence = const Value.absent(),
    this.isEstimate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       mealLogId = Value(mealLogId),
       foodNameSnapshot = Value(foodNameSnapshot),
       grams = Value(grams),
       kcal = Value(kcal),
       proteinG = Value(proteinG),
       carbsG = Value(carbsG),
       fatG = Value(fatG);
  static Insertable<MealItemsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? mealLogId,
    Expression<String>? foodId,
    Expression<String>? customFoodId,
    Expression<String>? foodNameSnapshot,
    Expression<double>? grams,
    Expression<double>? kcal,
    Expression<double>? proteinG,
    Expression<double>? carbsG,
    Expression<double>? fatG,
    Expression<double>? fiberG,
    Expression<double>? sodiumMg,
    Expression<String>? confidence,
    Expression<bool>? isEstimate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (mealLogId != null) 'meal_log_id': mealLogId,
      if (foodId != null) 'food_id': foodId,
      if (customFoodId != null) 'custom_food_id': customFoodId,
      if (foodNameSnapshot != null) 'food_name_snapshot': foodNameSnapshot,
      if (grams != null) 'grams': grams,
      if (kcal != null) 'kcal': kcal,
      if (proteinG != null) 'protein_g': proteinG,
      if (carbsG != null) 'carbs_g': carbsG,
      if (fatG != null) 'fat_g': fatG,
      if (fiberG != null) 'fiber_g': fiberG,
      if (sodiumMg != null) 'sodium_mg': sodiumMg,
      if (confidence != null) 'confidence': confidence,
      if (isEstimate != null) 'is_estimate': isEstimate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealItemsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? mealLogId,
    Value<String?>? foodId,
    Value<String?>? customFoodId,
    Value<String>? foodNameSnapshot,
    Value<double>? grams,
    Value<double>? kcal,
    Value<double>? proteinG,
    Value<double>? carbsG,
    Value<double>? fatG,
    Value<double>? fiberG,
    Value<double>? sodiumMg,
    Value<String?>? confidence,
    Value<bool>? isEstimate,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return MealItemsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      mealLogId: mealLogId ?? this.mealLogId,
      foodId: foodId ?? this.foodId,
      customFoodId: customFoodId ?? this.customFoodId,
      foodNameSnapshot: foodNameSnapshot ?? this.foodNameSnapshot,
      grams: grams ?? this.grams,
      kcal: kcal ?? this.kcal,
      proteinG: proteinG ?? this.proteinG,
      carbsG: carbsG ?? this.carbsG,
      fatG: fatG ?? this.fatG,
      fiberG: fiberG ?? this.fiberG,
      sodiumMg: sodiumMg ?? this.sodiumMg,
      confidence: confidence ?? this.confidence,
      isEstimate: isEstimate ?? this.isEstimate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (mealLogId.present) {
      map['meal_log_id'] = Variable<String>(mealLogId.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (customFoodId.present) {
      map['custom_food_id'] = Variable<String>(customFoodId.value);
    }
    if (foodNameSnapshot.present) {
      map['food_name_snapshot'] = Variable<String>(foodNameSnapshot.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (proteinG.present) {
      map['protein_g'] = Variable<double>(proteinG.value);
    }
    if (carbsG.present) {
      map['carbs_g'] = Variable<double>(carbsG.value);
    }
    if (fatG.present) {
      map['fat_g'] = Variable<double>(fatG.value);
    }
    if (fiberG.present) {
      map['fiber_g'] = Variable<double>(fiberG.value);
    }
    if (sodiumMg.present) {
      map['sodium_mg'] = Variable<double>(sodiumMg.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<String>(confidence.value);
    }
    if (isEstimate.present) {
      map['is_estimate'] = Variable<bool>(isEstimate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealItemsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('mealLogId: $mealLogId, ')
          ..write('foodId: $foodId, ')
          ..write('customFoodId: $customFoodId, ')
          ..write('foodNameSnapshot: $foodNameSnapshot, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('fiberG: $fiberG, ')
          ..write('sodiumMg: $sodiumMg, ')
          ..write('confidence: $confidence, ')
          ..write('isEstimate: $isEstimate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatThreadsTableTable extends ChatThreadsTable
    with TableInfo<$ChatThreadsTableTable, ChatThreadsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatThreadsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Coach'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    title,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_threads_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatThreadsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatThreadsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatThreadsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ChatThreadsTableTable createAlias(String alias) {
    return $ChatThreadsTableTable(attachedDatabase, alias);
  }
}

class ChatThreadsTableData extends DataClass
    implements Insertable<ChatThreadsTableData> {
  final String id;
  final String userId;
  final String title;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const ChatThreadsTableData({
    required this.id,
    required this.userId,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['title'] = Variable<String>(title);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ChatThreadsTableCompanion toCompanion(bool nullToAbsent) {
    return ChatThreadsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      title: Value(title),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ChatThreadsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatThreadsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      title: serializer.fromJson<String>(json['title']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'title': serializer.toJson<String>(title),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ChatThreadsTableData copyWith({
    String? id,
    String? userId,
    String? title,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ChatThreadsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    title: title ?? this.title,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ChatThreadsTableData copyWithCompanion(ChatThreadsTableCompanion data) {
    return ChatThreadsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      title: data.title.present ? data.title.value : this.title,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatThreadsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userId, title, createdAt, updatedAt, deletedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatThreadsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.title == this.title &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class ChatThreadsTableCompanion extends UpdateCompanion<ChatThreadsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> title;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ChatThreadsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.title = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatThreadsTableCompanion.insert({
    required String id,
    required String userId,
    this.title = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId);
  static Insertable<ChatThreadsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? title,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (title != null) 'title': title,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatThreadsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? title,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ChatThreadsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatThreadsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatMessagesTableTable extends ChatMessagesTable
    with TableInfo<$ChatMessagesTableTable, ChatMessagesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatMessagesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _threadIdMeta = const VerificationMeta(
    'threadId',
  );
  @override
  late final GeneratedColumn<String> threadId = GeneratedColumn<String>(
    'thread_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelIdMeta = const VerificationMeta(
    'modelId',
  );
  @override
  late final GeneratedColumn<String> modelId = GeneratedColumn<String>(
    'model_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    threadId,
    role,
    content,
    provider,
    modelId,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_messages_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatMessagesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('thread_id')) {
      context.handle(
        _threadIdMeta,
        threadId.isAcceptableOrUnknown(data['thread_id']!, _threadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_threadIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    }
    if (data.containsKey('model_id')) {
      context.handle(
        _modelIdMeta,
        modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatMessagesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatMessagesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      threadId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thread_id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      ),
      modelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ChatMessagesTableTable createAlias(String alias) {
    return $ChatMessagesTableTable(attachedDatabase, alias);
  }
}

class ChatMessagesTableData extends DataClass
    implements Insertable<ChatMessagesTableData> {
  final String id;
  final String userId;
  final String threadId;
  final String role;
  final String content;
  final String? provider;
  final String? modelId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const ChatMessagesTableData({
    required this.id,
    required this.userId,
    required this.threadId,
    required this.role,
    required this.content,
    this.provider,
    this.modelId,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['thread_id'] = Variable<String>(threadId);
    map['role'] = Variable<String>(role);
    map['content'] = Variable<String>(content);
    if (!nullToAbsent || provider != null) {
      map['provider'] = Variable<String>(provider);
    }
    if (!nullToAbsent || modelId != null) {
      map['model_id'] = Variable<String>(modelId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ChatMessagesTableCompanion toCompanion(bool nullToAbsent) {
    return ChatMessagesTableCompanion(
      id: Value(id),
      userId: Value(userId),
      threadId: Value(threadId),
      role: Value(role),
      content: Value(content),
      provider: provider == null && nullToAbsent
          ? const Value.absent()
          : Value(provider),
      modelId: modelId == null && nullToAbsent
          ? const Value.absent()
          : Value(modelId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ChatMessagesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatMessagesTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      threadId: serializer.fromJson<String>(json['threadId']),
      role: serializer.fromJson<String>(json['role']),
      content: serializer.fromJson<String>(json['content']),
      provider: serializer.fromJson<String?>(json['provider']),
      modelId: serializer.fromJson<String?>(json['modelId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'threadId': serializer.toJson<String>(threadId),
      'role': serializer.toJson<String>(role),
      'content': serializer.toJson<String>(content),
      'provider': serializer.toJson<String?>(provider),
      'modelId': serializer.toJson<String?>(modelId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ChatMessagesTableData copyWith({
    String? id,
    String? userId,
    String? threadId,
    String? role,
    String? content,
    Value<String?> provider = const Value.absent(),
    Value<String?> modelId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ChatMessagesTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    threadId: threadId ?? this.threadId,
    role: role ?? this.role,
    content: content ?? this.content,
    provider: provider.present ? provider.value : this.provider,
    modelId: modelId.present ? modelId.value : this.modelId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ChatMessagesTableData copyWithCompanion(ChatMessagesTableCompanion data) {
    return ChatMessagesTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      threadId: data.threadId.present ? data.threadId.value : this.threadId,
      role: data.role.present ? data.role.value : this.role,
      content: data.content.present ? data.content.value : this.content,
      provider: data.provider.present ? data.provider.value : this.provider,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessagesTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('threadId: $threadId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('provider: $provider, ')
          ..write('modelId: $modelId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    threadId,
    role,
    content,
    provider,
    modelId,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatMessagesTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.threadId == this.threadId &&
          other.role == this.role &&
          other.content == this.content &&
          other.provider == this.provider &&
          other.modelId == this.modelId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class ChatMessagesTableCompanion
    extends UpdateCompanion<ChatMessagesTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> threadId;
  final Value<String> role;
  final Value<String> content;
  final Value<String?> provider;
  final Value<String?> modelId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ChatMessagesTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.threadId = const Value.absent(),
    this.role = const Value.absent(),
    this.content = const Value.absent(),
    this.provider = const Value.absent(),
    this.modelId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatMessagesTableCompanion.insert({
    required String id,
    required String userId,
    required String threadId,
    required String role,
    required String content,
    this.provider = const Value.absent(),
    this.modelId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       threadId = Value(threadId),
       role = Value(role),
       content = Value(content);
  static Insertable<ChatMessagesTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? threadId,
    Expression<String>? role,
    Expression<String>? content,
    Expression<String>? provider,
    Expression<String>? modelId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (threadId != null) 'thread_id': threadId,
      if (role != null) 'role': role,
      if (content != null) 'content': content,
      if (provider != null) 'provider': provider,
      if (modelId != null) 'model_id': modelId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatMessagesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? threadId,
    Value<String>? role,
    Value<String>? content,
    Value<String?>? provider,
    Value<String?>? modelId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ChatMessagesTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      threadId: threadId ?? this.threadId,
      role: role ?? this.role,
      content: content ?? this.content,
      provider: provider ?? this.provider,
      modelId: modelId ?? this.modelId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (threadId.present) {
      map['thread_id'] = Variable<String>(threadId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<String>(modelId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessagesTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('threadId: $threadId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('provider: $provider, ')
          ..write('modelId: $modelId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxTableTable extends SyncOutboxTable
    with TableInfo<$SyncOutboxTableTable, SyncOutboxTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _targetTableMeta = const VerificationMeta(
    'targetTable',
  );
  @override
  late final GeneratedColumn<String> targetTable = GeneratedColumn<String>(
    'target_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queuedAtMeta = const VerificationMeta(
    'queuedAt',
  );
  @override
  late final GeneratedColumn<DateTime> queuedAt = GeneratedColumn<DateTime>(
    'queued_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    seq,
    targetTable,
    recordId,
    operation,
    payloadJson,
    queuedAt,
    retryCount,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncOutboxTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    }
    if (data.containsKey('target_table')) {
      context.handle(
        _targetTableMeta,
        targetTable.isAcceptableOrUnknown(
          data['target_table']!,
          _targetTableMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetTableMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('queued_at')) {
      context.handle(
        _queuedAtMeta,
        queuedAt.isAcceptableOrUnknown(data['queued_at']!, _queuedAtMeta),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {seq};
  @override
  SyncOutboxTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxTableData(
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      targetTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_table'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      queuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}queued_at'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $SyncOutboxTableTable createAlias(String alias) {
    return $SyncOutboxTableTable(attachedDatabase, alias);
  }
}

class SyncOutboxTableData extends DataClass
    implements Insertable<SyncOutboxTableData> {
  final int seq;
  final String targetTable;
  final String recordId;
  final String operation;
  final String payloadJson;
  final DateTime queuedAt;
  final int retryCount;
  final String? lastError;
  const SyncOutboxTableData({
    required this.seq,
    required this.targetTable,
    required this.recordId,
    required this.operation,
    required this.payloadJson,
    required this.queuedAt,
    required this.retryCount,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['seq'] = Variable<int>(seq);
    map['target_table'] = Variable<String>(targetTable);
    map['record_id'] = Variable<String>(recordId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  SyncOutboxTableCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxTableCompanion(
      seq: Value(seq),
      targetTable: Value(targetTable),
      recordId: Value(recordId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      queuedAt: Value(queuedAt),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory SyncOutboxTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxTableData(
      seq: serializer.fromJson<int>(json['seq']),
      targetTable: serializer.fromJson<String>(json['targetTable']),
      recordId: serializer.fromJson<String>(json['recordId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'seq': serializer.toJson<int>(seq),
      'targetTable': serializer.toJson<String>(targetTable),
      'recordId': serializer.toJson<String>(recordId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  SyncOutboxTableData copyWith({
    int? seq,
    String? targetTable,
    String? recordId,
    String? operation,
    String? payloadJson,
    DateTime? queuedAt,
    int? retryCount,
    Value<String?> lastError = const Value.absent(),
  }) => SyncOutboxTableData(
    seq: seq ?? this.seq,
    targetTable: targetTable ?? this.targetTable,
    recordId: recordId ?? this.recordId,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    queuedAt: queuedAt ?? this.queuedAt,
    retryCount: retryCount ?? this.retryCount,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  SyncOutboxTableData copyWithCompanion(SyncOutboxTableCompanion data) {
    return SyncOutboxTableData(
      seq: data.seq.present ? data.seq.value : this.seq,
      targetTable: data.targetTable.present
          ? data.targetTable.value
          : this.targetTable,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxTableData(')
          ..write('seq: $seq, ')
          ..write('targetTable: $targetTable, ')
          ..write('recordId: $recordId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    seq,
    targetTable,
    recordId,
    operation,
    payloadJson,
    queuedAt,
    retryCount,
    lastError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxTableData &&
          other.seq == this.seq &&
          other.targetTable == this.targetTable &&
          other.recordId == this.recordId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.queuedAt == this.queuedAt &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError);
}

class SyncOutboxTableCompanion extends UpdateCompanion<SyncOutboxTableData> {
  final Value<int> seq;
  final Value<String> targetTable;
  final Value<String> recordId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<DateTime> queuedAt;
  final Value<int> retryCount;
  final Value<String?> lastError;
  const SyncOutboxTableCompanion({
    this.seq = const Value.absent(),
    this.targetTable = const Value.absent(),
    this.recordId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
  });
  SyncOutboxTableCompanion.insert({
    this.seq = const Value.absent(),
    required String targetTable,
    required String recordId,
    required String operation,
    required String payloadJson,
    this.queuedAt = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
  }) : targetTable = Value(targetTable),
       recordId = Value(recordId),
       operation = Value(operation),
       payloadJson = Value(payloadJson);
  static Insertable<SyncOutboxTableData> custom({
    Expression<int>? seq,
    Expression<String>? targetTable,
    Expression<String>? recordId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<DateTime>? queuedAt,
    Expression<int>? retryCount,
    Expression<String>? lastError,
  }) {
    return RawValuesInsertable({
      if (seq != null) 'seq': seq,
      if (targetTable != null) 'target_table': targetTable,
      if (recordId != null) 'record_id': recordId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
    });
  }

  SyncOutboxTableCompanion copyWith({
    Value<int>? seq,
    Value<String>? targetTable,
    Value<String>? recordId,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<DateTime>? queuedAt,
    Value<int>? retryCount,
    Value<String?>? lastError,
  }) {
    return SyncOutboxTableCompanion(
      seq: seq ?? this.seq,
      targetTable: targetTable ?? this.targetTable,
      recordId: recordId ?? this.recordId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      queuedAt: queuedAt ?? this.queuedAt,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (targetTable.present) {
      map['target_table'] = Variable<String>(targetTable.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (queuedAt.present) {
      map['queued_at'] = Variable<DateTime>(queuedAt.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxTableCompanion(')
          ..write('seq: $seq, ')
          ..write('targetTable: $targetTable, ')
          ..write('recordId: $recordId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }
}

class $SyncCursorTableTable extends SyncCursorTable
    with TableInfo<$SyncCursorTableTable, SyncCursorTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCursorTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _targetTableMeta = const VerificationMeta(
    'targetTable',
  );
  @override
  late final GeneratedColumn<String> targetTable = GeneratedColumn<String>(
    'target_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [targetTable, lastSyncedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_cursor_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCursorTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('target_table')) {
      context.handle(
        _targetTableMeta,
        targetTable.isAcceptableOrUnknown(
          data['target_table']!,
          _targetTableMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetTableMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {targetTable};
  @override
  SyncCursorTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCursorTableData(
      targetTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_table'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      )!,
    );
  }

  @override
  $SyncCursorTableTable createAlias(String alias) {
    return $SyncCursorTableTable(attachedDatabase, alias);
  }
}

class SyncCursorTableData extends DataClass
    implements Insertable<SyncCursorTableData> {
  final String targetTable;
  final DateTime lastSyncedAt;
  const SyncCursorTableData({
    required this.targetTable,
    required this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['target_table'] = Variable<String>(targetTable);
    map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    return map;
  }

  SyncCursorTableCompanion toCompanion(bool nullToAbsent) {
    return SyncCursorTableCompanion(
      targetTable: Value(targetTable),
      lastSyncedAt: Value(lastSyncedAt),
    );
  }

  factory SyncCursorTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCursorTableData(
      targetTable: serializer.fromJson<String>(json['targetTable']),
      lastSyncedAt: serializer.fromJson<DateTime>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'targetTable': serializer.toJson<String>(targetTable),
      'lastSyncedAt': serializer.toJson<DateTime>(lastSyncedAt),
    };
  }

  SyncCursorTableData copyWith({String? targetTable, DateTime? lastSyncedAt}) =>
      SyncCursorTableData(
        targetTable: targetTable ?? this.targetTable,
        lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      );
  SyncCursorTableData copyWithCompanion(SyncCursorTableCompanion data) {
    return SyncCursorTableData(
      targetTable: data.targetTable.present
          ? data.targetTable.value
          : this.targetTable,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorTableData(')
          ..write('targetTable: $targetTable, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(targetTable, lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCursorTableData &&
          other.targetTable == this.targetTable &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class SyncCursorTableCompanion extends UpdateCompanion<SyncCursorTableData> {
  final Value<String> targetTable;
  final Value<DateTime> lastSyncedAt;
  final Value<int> rowid;
  const SyncCursorTableCompanion({
    this.targetTable = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncCursorTableCompanion.insert({
    required String targetTable,
    required DateTime lastSyncedAt,
    this.rowid = const Value.absent(),
  }) : targetTable = Value(targetTable),
       lastSyncedAt = Value(lastSyncedAt);
  static Insertable<SyncCursorTableData> custom({
    Expression<String>? targetTable,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (targetTable != null) 'target_table': targetTable,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncCursorTableCompanion copyWith({
    Value<String>? targetTable,
    Value<DateTime>? lastSyncedAt,
    Value<int>? rowid,
  }) {
    return SyncCursorTableCompanion(
      targetTable: targetTable ?? this.targetTable,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (targetTable.present) {
      map['target_table'] = Variable<String>(targetTable.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorTableCompanion(')
          ..write('targetTable: $targetTable, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$ZunoDatabase extends GeneratedDatabase {
  _$ZunoDatabase(QueryExecutor e) : super(e);
  $ZunoDatabaseManager get managers => $ZunoDatabaseManager(this);
  late final $UserSettingsTableTable userSettingsTable =
      $UserSettingsTableTable(this);
  late final $BodyMetricsTableTable bodyMetricsTable = $BodyMetricsTableTable(
    this,
  );
  late final $WeeklyCheckinsTableTable weeklyCheckinsTable =
      $WeeklyCheckinsTableTable(this);
  late final $ExercisesTableTable exercisesTable = $ExercisesTableTable(this);
  late final $PlansTableTable plansTable = $PlansTableTable(this);
  late final $PlanDaysTableTable planDaysTable = $PlanDaysTableTable(this);
  late final $PlanExercisesTableTable planExercisesTable =
      $PlanExercisesTableTable(this);
  late final $WorkoutSessionsTableTable workoutSessionsTable =
      $WorkoutSessionsTableTable(this);
  late final $SessionExercisesTableTable sessionExercisesTable =
      $SessionExercisesTableTable(this);
  late final $SetsTableTable setsTable = $SetsTableTable(this);
  late final $FoodsTableTable foodsTable = $FoodsTableTable(this);
  late final $CustomFoodsTableTable customFoodsTable = $CustomFoodsTableTable(
    this,
  );
  late final $MealLogsTableTable mealLogsTable = $MealLogsTableTable(this);
  late final $MealItemsTableTable mealItemsTable = $MealItemsTableTable(this);
  late final $ChatThreadsTableTable chatThreadsTable = $ChatThreadsTableTable(
    this,
  );
  late final $ChatMessagesTableTable chatMessagesTable =
      $ChatMessagesTableTable(this);
  late final $SyncOutboxTableTable syncOutboxTable = $SyncOutboxTableTable(
    this,
  );
  late final $SyncCursorTableTable syncCursorTable = $SyncCursorTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userSettingsTable,
    bodyMetricsTable,
    weeklyCheckinsTable,
    exercisesTable,
    plansTable,
    planDaysTable,
    planExercisesTable,
    workoutSessionsTable,
    sessionExercisesTable,
    setsTable,
    foodsTable,
    customFoodsTable,
    mealLogsTable,
    mealItemsTable,
    chatThreadsTable,
    chatMessagesTable,
    syncOutboxTable,
    syncCursorTable,
  ];
}

typedef $$UserSettingsTableTableCreateCompanionBuilder =
    UserSettingsTableCompanion Function({
      required String id,
      required String userId,
      Value<String?> preferredName,
      Value<int?> birthYear,
      Value<String?> sex,
      Value<double?> heightCm,
      Value<double?> experienceYears,
      Value<String?> goal,
      Value<int?> trainingDaysPerWeek,
      Value<String> trainingWeekdaysJson,
      Value<int?> sessionLengthMin,
      Value<String?> equipmentAccess,
      Value<String> injuriesNotes,
      Value<String> unitSystem,
      Value<double> plateWeightKg,
      Value<int> defaultRestSec,
      Value<String?> activityLevel,
      Value<String?> dietPreference,
      Value<int?> calorieTargetKcal,
      Value<double?> proteinTargetG,
      Value<double?> fatTargetG,
      Value<double?> carbsTargetG,
      Value<int> weeklyHardSetsTarget,
      Value<bool> treadmillPromptEnabled,
      Value<bool> timerVibrate,
      Value<bool> onboardingCompleted,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$UserSettingsTableTableUpdateCompanionBuilder =
    UserSettingsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String?> preferredName,
      Value<int?> birthYear,
      Value<String?> sex,
      Value<double?> heightCm,
      Value<double?> experienceYears,
      Value<String?> goal,
      Value<int?> trainingDaysPerWeek,
      Value<String> trainingWeekdaysJson,
      Value<int?> sessionLengthMin,
      Value<String?> equipmentAccess,
      Value<String> injuriesNotes,
      Value<String> unitSystem,
      Value<double> plateWeightKg,
      Value<int> defaultRestSec,
      Value<String?> activityLevel,
      Value<String?> dietPreference,
      Value<int?> calorieTargetKcal,
      Value<double?> proteinTargetG,
      Value<double?> fatTargetG,
      Value<double?> carbsTargetG,
      Value<int> weeklyHardSetsTarget,
      Value<bool> treadmillPromptEnabled,
      Value<bool> timerVibrate,
      Value<bool> onboardingCompleted,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$UserSettingsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredName => $composableBuilder(
    column: $table.preferredName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get experienceYears => $composableBuilder(
    column: $table.experienceYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trainingDaysPerWeek => $composableBuilder(
    column: $table.trainingDaysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trainingWeekdaysJson => $composableBuilder(
    column: $table.trainingWeekdaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionLengthMin => $composableBuilder(
    column: $table.sessionLengthMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipmentAccess => $composableBuilder(
    column: $table.equipmentAccess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get injuriesNotes => $composableBuilder(
    column: $table.injuriesNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get plateWeightKg => $composableBuilder(
    column: $table.plateWeightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultRestSec => $composableBuilder(
    column: $table.defaultRestSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dietPreference => $composableBuilder(
    column: $table.dietPreference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get calorieTargetKcal => $composableBuilder(
    column: $table.calorieTargetKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinTargetG => $composableBuilder(
    column: $table.proteinTargetG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatTargetG => $composableBuilder(
    column: $table.fatTargetG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsTargetG => $composableBuilder(
    column: $table.carbsTargetG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyHardSetsTarget => $composableBuilder(
    column: $table.weeklyHardSetsTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get treadmillPromptEnabled => $composableBuilder(
    column: $table.treadmillPromptEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get timerVibrate => $composableBuilder(
    column: $table.timerVibrate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserSettingsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredName => $composableBuilder(
    column: $table.preferredName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get experienceYears => $composableBuilder(
    column: $table.experienceYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trainingDaysPerWeek => $composableBuilder(
    column: $table.trainingDaysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trainingWeekdaysJson => $composableBuilder(
    column: $table.trainingWeekdaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionLengthMin => $composableBuilder(
    column: $table.sessionLengthMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipmentAccess => $composableBuilder(
    column: $table.equipmentAccess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get injuriesNotes => $composableBuilder(
    column: $table.injuriesNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get plateWeightKg => $composableBuilder(
    column: $table.plateWeightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultRestSec => $composableBuilder(
    column: $table.defaultRestSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dietPreference => $composableBuilder(
    column: $table.dietPreference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get calorieTargetKcal => $composableBuilder(
    column: $table.calorieTargetKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinTargetG => $composableBuilder(
    column: $table.proteinTargetG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatTargetG => $composableBuilder(
    column: $table.fatTargetG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsTargetG => $composableBuilder(
    column: $table.carbsTargetG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyHardSetsTarget => $composableBuilder(
    column: $table.weeklyHardSetsTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get treadmillPromptEnabled => $composableBuilder(
    column: $table.treadmillPromptEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get timerVibrate => $composableBuilder(
    column: $table.timerVibrate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserSettingsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get preferredName => $composableBuilder(
    column: $table.preferredName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get birthYear =>
      $composableBuilder(column: $table.birthYear, builder: (column) => column);

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<double> get experienceYears => $composableBuilder(
    column: $table.experienceYears,
    builder: (column) => column,
  );

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<int> get trainingDaysPerWeek => $composableBuilder(
    column: $table.trainingDaysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trainingWeekdaysJson => $composableBuilder(
    column: $table.trainingWeekdaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionLengthMin => $composableBuilder(
    column: $table.sessionLengthMin,
    builder: (column) => column,
  );

  GeneratedColumn<String> get equipmentAccess => $composableBuilder(
    column: $table.equipmentAccess,
    builder: (column) => column,
  );

  GeneratedColumn<String> get injuriesNotes => $composableBuilder(
    column: $table.injuriesNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => column,
  );

  GeneratedColumn<double> get plateWeightKg => $composableBuilder(
    column: $table.plateWeightKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultRestSec => $composableBuilder(
    column: $table.defaultRestSec,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dietPreference => $composableBuilder(
    column: $table.dietPreference,
    builder: (column) => column,
  );

  GeneratedColumn<int> get calorieTargetKcal => $composableBuilder(
    column: $table.calorieTargetKcal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinTargetG => $composableBuilder(
    column: $table.proteinTargetG,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatTargetG => $composableBuilder(
    column: $table.fatTargetG,
    builder: (column) => column,
  );

  GeneratedColumn<double> get carbsTargetG => $composableBuilder(
    column: $table.carbsTargetG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyHardSetsTarget => $composableBuilder(
    column: $table.weeklyHardSetsTarget,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get treadmillPromptEnabled => $composableBuilder(
    column: $table.treadmillPromptEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get timerVibrate => $composableBuilder(
    column: $table.timerVibrate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$UserSettingsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $UserSettingsTableTable,
          UserSettingsTableData,
          $$UserSettingsTableTableFilterComposer,
          $$UserSettingsTableTableOrderingComposer,
          $$UserSettingsTableTableAnnotationComposer,
          $$UserSettingsTableTableCreateCompanionBuilder,
          $$UserSettingsTableTableUpdateCompanionBuilder,
          (
            UserSettingsTableData,
            BaseReferences<
              _$ZunoDatabase,
              $UserSettingsTableTable,
              UserSettingsTableData
            >,
          ),
          UserSettingsTableData,
          PrefetchHooks Function()
        > {
  $$UserSettingsTableTableTableManager(
    _$ZunoDatabase db,
    $UserSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> preferredName = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<String?> sex = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<double?> experienceYears = const Value.absent(),
                Value<String?> goal = const Value.absent(),
                Value<int?> trainingDaysPerWeek = const Value.absent(),
                Value<String> trainingWeekdaysJson = const Value.absent(),
                Value<int?> sessionLengthMin = const Value.absent(),
                Value<String?> equipmentAccess = const Value.absent(),
                Value<String> injuriesNotes = const Value.absent(),
                Value<String> unitSystem = const Value.absent(),
                Value<double> plateWeightKg = const Value.absent(),
                Value<int> defaultRestSec = const Value.absent(),
                Value<String?> activityLevel = const Value.absent(),
                Value<String?> dietPreference = const Value.absent(),
                Value<int?> calorieTargetKcal = const Value.absent(),
                Value<double?> proteinTargetG = const Value.absent(),
                Value<double?> fatTargetG = const Value.absent(),
                Value<double?> carbsTargetG = const Value.absent(),
                Value<int> weeklyHardSetsTarget = const Value.absent(),
                Value<bool> treadmillPromptEnabled = const Value.absent(),
                Value<bool> timerVibrate = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsTableCompanion(
                id: id,
                userId: userId,
                preferredName: preferredName,
                birthYear: birthYear,
                sex: sex,
                heightCm: heightCm,
                experienceYears: experienceYears,
                goal: goal,
                trainingDaysPerWeek: trainingDaysPerWeek,
                trainingWeekdaysJson: trainingWeekdaysJson,
                sessionLengthMin: sessionLengthMin,
                equipmentAccess: equipmentAccess,
                injuriesNotes: injuriesNotes,
                unitSystem: unitSystem,
                plateWeightKg: plateWeightKg,
                defaultRestSec: defaultRestSec,
                activityLevel: activityLevel,
                dietPreference: dietPreference,
                calorieTargetKcal: calorieTargetKcal,
                proteinTargetG: proteinTargetG,
                fatTargetG: fatTargetG,
                carbsTargetG: carbsTargetG,
                weeklyHardSetsTarget: weeklyHardSetsTarget,
                treadmillPromptEnabled: treadmillPromptEnabled,
                timerVibrate: timerVibrate,
                onboardingCompleted: onboardingCompleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> preferredName = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<String?> sex = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<double?> experienceYears = const Value.absent(),
                Value<String?> goal = const Value.absent(),
                Value<int?> trainingDaysPerWeek = const Value.absent(),
                Value<String> trainingWeekdaysJson = const Value.absent(),
                Value<int?> sessionLengthMin = const Value.absent(),
                Value<String?> equipmentAccess = const Value.absent(),
                Value<String> injuriesNotes = const Value.absent(),
                Value<String> unitSystem = const Value.absent(),
                Value<double> plateWeightKg = const Value.absent(),
                Value<int> defaultRestSec = const Value.absent(),
                Value<String?> activityLevel = const Value.absent(),
                Value<String?> dietPreference = const Value.absent(),
                Value<int?> calorieTargetKcal = const Value.absent(),
                Value<double?> proteinTargetG = const Value.absent(),
                Value<double?> fatTargetG = const Value.absent(),
                Value<double?> carbsTargetG = const Value.absent(),
                Value<int> weeklyHardSetsTarget = const Value.absent(),
                Value<bool> treadmillPromptEnabled = const Value.absent(),
                Value<bool> timerVibrate = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsTableCompanion.insert(
                id: id,
                userId: userId,
                preferredName: preferredName,
                birthYear: birthYear,
                sex: sex,
                heightCm: heightCm,
                experienceYears: experienceYears,
                goal: goal,
                trainingDaysPerWeek: trainingDaysPerWeek,
                trainingWeekdaysJson: trainingWeekdaysJson,
                sessionLengthMin: sessionLengthMin,
                equipmentAccess: equipmentAccess,
                injuriesNotes: injuriesNotes,
                unitSystem: unitSystem,
                plateWeightKg: plateWeightKg,
                defaultRestSec: defaultRestSec,
                activityLevel: activityLevel,
                dietPreference: dietPreference,
                calorieTargetKcal: calorieTargetKcal,
                proteinTargetG: proteinTargetG,
                fatTargetG: fatTargetG,
                carbsTargetG: carbsTargetG,
                weeklyHardSetsTarget: weeklyHardSetsTarget,
                treadmillPromptEnabled: treadmillPromptEnabled,
                timerVibrate: timerVibrate,
                onboardingCompleted: onboardingCompleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserSettingsTableTable, UserSettingsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$ZunoDatabase,
                    $UserSettingsTableTable,
                    UserSettingsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $UserSettingsTableTable,
      UserSettingsTableData,
      $$UserSettingsTableTableFilterComposer,
      $$UserSettingsTableTableOrderingComposer,
      $$UserSettingsTableTableAnnotationComposer,
      $$UserSettingsTableTableCreateCompanionBuilder,
      $$UserSettingsTableTableUpdateCompanionBuilder,
      (
        UserSettingsTableData,
        BaseReferences<
          _$ZunoDatabase,
          $UserSettingsTableTable,
          UserSettingsTableData
        >,
      ),
      UserSettingsTableData,
      PrefetchHooks Function()
    >;
typedef $$BodyMetricsTableTableCreateCompanionBuilder =
    BodyMetricsTableCompanion Function({
      required String id,
      required String userId,
      required String recordedOn,
      Value<double?> weightKg,
      Value<double?> neckCm,
      Value<double?> waistCm,
      Value<double?> hipCm,
      Value<double?> chestCm,
      Value<double?> armCm,
      Value<double?> thighCm,
      Value<double?> manualBodyFatPct,
      Value<double?> navyBodyFatPct,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$BodyMetricsTableTableUpdateCompanionBuilder =
    BodyMetricsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> recordedOn,
      Value<double?> weightKg,
      Value<double?> neckCm,
      Value<double?> waistCm,
      Value<double?> hipCm,
      Value<double?> chestCm,
      Value<double?> armCm,
      Value<double?> thighCm,
      Value<double?> manualBodyFatPct,
      Value<double?> navyBodyFatPct,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$BodyMetricsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $BodyMetricsTableTable> {
  $$BodyMetricsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordedOn => $composableBuilder(
    column: $table.recordedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get neckCm => $composableBuilder(
    column: $table.neckCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waistCm => $composableBuilder(
    column: $table.waistCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hipCm => $composableBuilder(
    column: $table.hipCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get chestCm => $composableBuilder(
    column: $table.chestCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get armCm => $composableBuilder(
    column: $table.armCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get thighCm => $composableBuilder(
    column: $table.thighCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get manualBodyFatPct => $composableBuilder(
    column: $table.manualBodyFatPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get navyBodyFatPct => $composableBuilder(
    column: $table.navyBodyFatPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BodyMetricsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $BodyMetricsTableTable> {
  $$BodyMetricsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordedOn => $composableBuilder(
    column: $table.recordedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get neckCm => $composableBuilder(
    column: $table.neckCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waistCm => $composableBuilder(
    column: $table.waistCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hipCm => $composableBuilder(
    column: $table.hipCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chestCm => $composableBuilder(
    column: $table.chestCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get armCm => $composableBuilder(
    column: $table.armCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get thighCm => $composableBuilder(
    column: $table.thighCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get manualBodyFatPct => $composableBuilder(
    column: $table.manualBodyFatPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get navyBodyFatPct => $composableBuilder(
    column: $table.navyBodyFatPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BodyMetricsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $BodyMetricsTableTable> {
  $$BodyMetricsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get recordedOn => $composableBuilder(
    column: $table.recordedOn,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get neckCm =>
      $composableBuilder(column: $table.neckCm, builder: (column) => column);

  GeneratedColumn<double> get waistCm =>
      $composableBuilder(column: $table.waistCm, builder: (column) => column);

  GeneratedColumn<double> get hipCm =>
      $composableBuilder(column: $table.hipCm, builder: (column) => column);

  GeneratedColumn<double> get chestCm =>
      $composableBuilder(column: $table.chestCm, builder: (column) => column);

  GeneratedColumn<double> get armCm =>
      $composableBuilder(column: $table.armCm, builder: (column) => column);

  GeneratedColumn<double> get thighCm =>
      $composableBuilder(column: $table.thighCm, builder: (column) => column);

  GeneratedColumn<double> get manualBodyFatPct => $composableBuilder(
    column: $table.manualBodyFatPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get navyBodyFatPct => $composableBuilder(
    column: $table.navyBodyFatPct,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$BodyMetricsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $BodyMetricsTableTable,
          BodyMetricsTableData,
          $$BodyMetricsTableTableFilterComposer,
          $$BodyMetricsTableTableOrderingComposer,
          $$BodyMetricsTableTableAnnotationComposer,
          $$BodyMetricsTableTableCreateCompanionBuilder,
          $$BodyMetricsTableTableUpdateCompanionBuilder,
          (
            BodyMetricsTableData,
            BaseReferences<
              _$ZunoDatabase,
              $BodyMetricsTableTable,
              BodyMetricsTableData
            >,
          ),
          BodyMetricsTableData,
          PrefetchHooks Function()
        > {
  $$BodyMetricsTableTableTableManager(
    _$ZunoDatabase db,
    $BodyMetricsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BodyMetricsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BodyMetricsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BodyMetricsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> recordedOn = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> neckCm = const Value.absent(),
                Value<double?> waistCm = const Value.absent(),
                Value<double?> hipCm = const Value.absent(),
                Value<double?> chestCm = const Value.absent(),
                Value<double?> armCm = const Value.absent(),
                Value<double?> thighCm = const Value.absent(),
                Value<double?> manualBodyFatPct = const Value.absent(),
                Value<double?> navyBodyFatPct = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BodyMetricsTableCompanion(
                id: id,
                userId: userId,
                recordedOn: recordedOn,
                weightKg: weightKg,
                neckCm: neckCm,
                waistCm: waistCm,
                hipCm: hipCm,
                chestCm: chestCm,
                armCm: armCm,
                thighCm: thighCm,
                manualBodyFatPct: manualBodyFatPct,
                navyBodyFatPct: navyBodyFatPct,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String recordedOn,
                Value<double?> weightKg = const Value.absent(),
                Value<double?> neckCm = const Value.absent(),
                Value<double?> waistCm = const Value.absent(),
                Value<double?> hipCm = const Value.absent(),
                Value<double?> chestCm = const Value.absent(),
                Value<double?> armCm = const Value.absent(),
                Value<double?> thighCm = const Value.absent(),
                Value<double?> manualBodyFatPct = const Value.absent(),
                Value<double?> navyBodyFatPct = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BodyMetricsTableCompanion.insert(
                id: id,
                userId: userId,
                recordedOn: recordedOn,
                weightKg: weightKg,
                neckCm: neckCm,
                waistCm: waistCm,
                hipCm: hipCm,
                chestCm: chestCm,
                armCm: armCm,
                thighCm: thighCm,
                manualBodyFatPct: manualBodyFatPct,
                navyBodyFatPct: navyBodyFatPct,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BodyMetricsTableTable, BodyMetricsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$ZunoDatabase,
                    $BodyMetricsTableTable,
                    BodyMetricsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BodyMetricsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $BodyMetricsTableTable,
      BodyMetricsTableData,
      $$BodyMetricsTableTableFilterComposer,
      $$BodyMetricsTableTableOrderingComposer,
      $$BodyMetricsTableTableAnnotationComposer,
      $$BodyMetricsTableTableCreateCompanionBuilder,
      $$BodyMetricsTableTableUpdateCompanionBuilder,
      (
        BodyMetricsTableData,
        BaseReferences<
          _$ZunoDatabase,
          $BodyMetricsTableTable,
          BodyMetricsTableData
        >,
      ),
      BodyMetricsTableData,
      PrefetchHooks Function()
    >;
typedef $$WeeklyCheckinsTableTableCreateCompanionBuilder =
    WeeklyCheckinsTableCompanion Function({
      required String id,
      required String userId,
      required String weekStart,
      Value<double?> weightKg,
      Value<double?> waistCm,
      Value<String> measurementsJson,
      Value<int?> sleepScore,
      Value<int?> energyScore,
      Value<int?> sorenessScore,
      Value<int?> stressScore,
      Value<int?> adherencePct,
      Value<int?> avgCaloriesKcal,
      Value<String> ruleTipsJson,
      Value<String?> coachSummary,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$WeeklyCheckinsTableTableUpdateCompanionBuilder =
    WeeklyCheckinsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> weekStart,
      Value<double?> weightKg,
      Value<double?> waistCm,
      Value<String> measurementsJson,
      Value<int?> sleepScore,
      Value<int?> energyScore,
      Value<int?> sorenessScore,
      Value<int?> stressScore,
      Value<int?> adherencePct,
      Value<int?> avgCaloriesKcal,
      Value<String> ruleTipsJson,
      Value<String?> coachSummary,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$WeeklyCheckinsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $WeeklyCheckinsTableTable> {
  $$WeeklyCheckinsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekStart => $composableBuilder(
    column: $table.weekStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waistCm => $composableBuilder(
    column: $table.waistCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurementsJson => $composableBuilder(
    column: $table.measurementsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepScore => $composableBuilder(
    column: $table.sleepScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get energyScore => $composableBuilder(
    column: $table.energyScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sorenessScore => $composableBuilder(
    column: $table.sorenessScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stressScore => $composableBuilder(
    column: $table.stressScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get adherencePct => $composableBuilder(
    column: $table.adherencePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avgCaloriesKcal => $composableBuilder(
    column: $table.avgCaloriesKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleTipsJson => $composableBuilder(
    column: $table.ruleTipsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coachSummary => $composableBuilder(
    column: $table.coachSummary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeeklyCheckinsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $WeeklyCheckinsTableTable> {
  $$WeeklyCheckinsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekStart => $composableBuilder(
    column: $table.weekStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waistCm => $composableBuilder(
    column: $table.waistCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurementsJson => $composableBuilder(
    column: $table.measurementsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepScore => $composableBuilder(
    column: $table.sleepScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get energyScore => $composableBuilder(
    column: $table.energyScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sorenessScore => $composableBuilder(
    column: $table.sorenessScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stressScore => $composableBuilder(
    column: $table.stressScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get adherencePct => $composableBuilder(
    column: $table.adherencePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avgCaloriesKcal => $composableBuilder(
    column: $table.avgCaloriesKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleTipsJson => $composableBuilder(
    column: $table.ruleTipsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coachSummary => $composableBuilder(
    column: $table.coachSummary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeeklyCheckinsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $WeeklyCheckinsTableTable> {
  $$WeeklyCheckinsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get weekStart =>
      $composableBuilder(column: $table.weekStart, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get waistCm =>
      $composableBuilder(column: $table.waistCm, builder: (column) => column);

  GeneratedColumn<String> get measurementsJson => $composableBuilder(
    column: $table.measurementsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepScore => $composableBuilder(
    column: $table.sleepScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get energyScore => $composableBuilder(
    column: $table.energyScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sorenessScore => $composableBuilder(
    column: $table.sorenessScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stressScore => $composableBuilder(
    column: $table.stressScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get adherencePct => $composableBuilder(
    column: $table.adherencePct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get avgCaloriesKcal => $composableBuilder(
    column: $table.avgCaloriesKcal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ruleTipsJson => $composableBuilder(
    column: $table.ruleTipsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coachSummary => $composableBuilder(
    column: $table.coachSummary,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$WeeklyCheckinsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $WeeklyCheckinsTableTable,
          WeeklyCheckinsTableData,
          $$WeeklyCheckinsTableTableFilterComposer,
          $$WeeklyCheckinsTableTableOrderingComposer,
          $$WeeklyCheckinsTableTableAnnotationComposer,
          $$WeeklyCheckinsTableTableCreateCompanionBuilder,
          $$WeeklyCheckinsTableTableUpdateCompanionBuilder,
          (
            WeeklyCheckinsTableData,
            BaseReferences<
              _$ZunoDatabase,
              $WeeklyCheckinsTableTable,
              WeeklyCheckinsTableData
            >,
          ),
          WeeklyCheckinsTableData,
          PrefetchHooks Function()
        > {
  $$WeeklyCheckinsTableTableTableManager(
    _$ZunoDatabase db,
    $WeeklyCheckinsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeeklyCheckinsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeeklyCheckinsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$WeeklyCheckinsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> weekStart = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> waistCm = const Value.absent(),
                Value<String> measurementsJson = const Value.absent(),
                Value<int?> sleepScore = const Value.absent(),
                Value<int?> energyScore = const Value.absent(),
                Value<int?> sorenessScore = const Value.absent(),
                Value<int?> stressScore = const Value.absent(),
                Value<int?> adherencePct = const Value.absent(),
                Value<int?> avgCaloriesKcal = const Value.absent(),
                Value<String> ruleTipsJson = const Value.absent(),
                Value<String?> coachSummary = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeeklyCheckinsTableCompanion(
                id: id,
                userId: userId,
                weekStart: weekStart,
                weightKg: weightKg,
                waistCm: waistCm,
                measurementsJson: measurementsJson,
                sleepScore: sleepScore,
                energyScore: energyScore,
                sorenessScore: sorenessScore,
                stressScore: stressScore,
                adherencePct: adherencePct,
                avgCaloriesKcal: avgCaloriesKcal,
                ruleTipsJson: ruleTipsJson,
                coachSummary: coachSummary,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String weekStart,
                Value<double?> weightKg = const Value.absent(),
                Value<double?> waistCm = const Value.absent(),
                Value<String> measurementsJson = const Value.absent(),
                Value<int?> sleepScore = const Value.absent(),
                Value<int?> energyScore = const Value.absent(),
                Value<int?> sorenessScore = const Value.absent(),
                Value<int?> stressScore = const Value.absent(),
                Value<int?> adherencePct = const Value.absent(),
                Value<int?> avgCaloriesKcal = const Value.absent(),
                Value<String> ruleTipsJson = const Value.absent(),
                Value<String?> coachSummary = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeeklyCheckinsTableCompanion.insert(
                id: id,
                userId: userId,
                weekStart: weekStart,
                weightKg: weightKg,
                waistCm: waistCm,
                measurementsJson: measurementsJson,
                sleepScore: sleepScore,
                energyScore: energyScore,
                sorenessScore: sorenessScore,
                stressScore: stressScore,
                adherencePct: adherencePct,
                avgCaloriesKcal: avgCaloriesKcal,
                ruleTipsJson: ruleTipsJson,
                coachSummary: coachSummary,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $WeeklyCheckinsTableTable,
                    WeeklyCheckinsTableData
                  >(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $WeeklyCheckinsTableTable,
                    WeeklyCheckinsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeeklyCheckinsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $WeeklyCheckinsTableTable,
      WeeklyCheckinsTableData,
      $$WeeklyCheckinsTableTableFilterComposer,
      $$WeeklyCheckinsTableTableOrderingComposer,
      $$WeeklyCheckinsTableTableAnnotationComposer,
      $$WeeklyCheckinsTableTableCreateCompanionBuilder,
      $$WeeklyCheckinsTableTableUpdateCompanionBuilder,
      (
        WeeklyCheckinsTableData,
        BaseReferences<
          _$ZunoDatabase,
          $WeeklyCheckinsTableTable,
          WeeklyCheckinsTableData
        >,
      ),
      WeeklyCheckinsTableData,
      PrefetchHooks Function()
    >;
typedef $$ExercisesTableTableCreateCompanionBuilder =
    ExercisesTableCompanion Function({
      required String id,
      required String slug,
      required String name,
      required String primaryMuscle,
      Value<String> secondaryMusclesJson,
      required String equipment,
      required String movementType,
      Value<int> defaultRepMin,
      Value<int> defaultRepMax,
      Value<double> loadIncrementKg,
      Value<String> cuesJson,
      Value<String> commonMistakesJson,
      Value<bool> isMostKnown,
      Value<bool> isBestPick,
      Value<String> evidenceNote,
      Value<String> traditionalNote,
      Value<String> swapSlugsJson,
      Value<String?> animationAssetKey,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ExercisesTableTableUpdateCompanionBuilder =
    ExercisesTableCompanion Function({
      Value<String> id,
      Value<String> slug,
      Value<String> name,
      Value<String> primaryMuscle,
      Value<String> secondaryMusclesJson,
      Value<String> equipment,
      Value<String> movementType,
      Value<int> defaultRepMin,
      Value<int> defaultRepMax,
      Value<double> loadIncrementKg,
      Value<String> cuesJson,
      Value<String> commonMistakesJson,
      Value<bool> isMostKnown,
      Value<bool> isBestPick,
      Value<String> evidenceNote,
      Value<String> traditionalNote,
      Value<String> swapSlugsJson,
      Value<String?> animationAssetKey,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$ExercisesTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $ExercisesTableTable> {
  $$ExercisesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryMuscle => $composableBuilder(
    column: $table.primaryMuscle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secondaryMusclesJson => $composableBuilder(
    column: $table.secondaryMusclesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultRepMin => $composableBuilder(
    column: $table.defaultRepMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultRepMax => $composableBuilder(
    column: $table.defaultRepMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get loadIncrementKg => $composableBuilder(
    column: $table.loadIncrementKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cuesJson => $composableBuilder(
    column: $table.cuesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commonMistakesJson => $composableBuilder(
    column: $table.commonMistakesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMostKnown => $composableBuilder(
    column: $table.isMostKnown,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBestPick => $composableBuilder(
    column: $table.isBestPick,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evidenceNote => $composableBuilder(
    column: $table.evidenceNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get traditionalNote => $composableBuilder(
    column: $table.traditionalNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get swapSlugsJson => $composableBuilder(
    column: $table.swapSlugsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animationAssetKey => $composableBuilder(
    column: $table.animationAssetKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExercisesTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $ExercisesTableTable> {
  $$ExercisesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryMuscle => $composableBuilder(
    column: $table.primaryMuscle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secondaryMusclesJson => $composableBuilder(
    column: $table.secondaryMusclesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultRepMin => $composableBuilder(
    column: $table.defaultRepMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultRepMax => $composableBuilder(
    column: $table.defaultRepMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get loadIncrementKg => $composableBuilder(
    column: $table.loadIncrementKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cuesJson => $composableBuilder(
    column: $table.cuesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commonMistakesJson => $composableBuilder(
    column: $table.commonMistakesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMostKnown => $composableBuilder(
    column: $table.isMostKnown,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBestPick => $composableBuilder(
    column: $table.isBestPick,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidenceNote => $composableBuilder(
    column: $table.evidenceNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get traditionalNote => $composableBuilder(
    column: $table.traditionalNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get swapSlugsJson => $composableBuilder(
    column: $table.swapSlugsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animationAssetKey => $composableBuilder(
    column: $table.animationAssetKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExercisesTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $ExercisesTableTable> {
  $$ExercisesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get primaryMuscle => $composableBuilder(
    column: $table.primaryMuscle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secondaryMusclesJson => $composableBuilder(
    column: $table.secondaryMusclesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get equipment =>
      $composableBuilder(column: $table.equipment, builder: (column) => column);

  GeneratedColumn<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultRepMin => $composableBuilder(
    column: $table.defaultRepMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultRepMax => $composableBuilder(
    column: $table.defaultRepMax,
    builder: (column) => column,
  );

  GeneratedColumn<double> get loadIncrementKg => $composableBuilder(
    column: $table.loadIncrementKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cuesJson =>
      $composableBuilder(column: $table.cuesJson, builder: (column) => column);

  GeneratedColumn<String> get commonMistakesJson => $composableBuilder(
    column: $table.commonMistakesJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isMostKnown => $composableBuilder(
    column: $table.isMostKnown,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBestPick => $composableBuilder(
    column: $table.isBestPick,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evidenceNote => $composableBuilder(
    column: $table.evidenceNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get traditionalNote => $composableBuilder(
    column: $table.traditionalNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get swapSlugsJson => $composableBuilder(
    column: $table.swapSlugsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animationAssetKey => $composableBuilder(
    column: $table.animationAssetKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$ExercisesTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $ExercisesTableTable,
          ExercisesTableData,
          $$ExercisesTableTableFilterComposer,
          $$ExercisesTableTableOrderingComposer,
          $$ExercisesTableTableAnnotationComposer,
          $$ExercisesTableTableCreateCompanionBuilder,
          $$ExercisesTableTableUpdateCompanionBuilder,
          (
            ExercisesTableData,
            BaseReferences<
              _$ZunoDatabase,
              $ExercisesTableTable,
              ExercisesTableData
            >,
          ),
          ExercisesTableData,
          PrefetchHooks Function()
        > {
  $$ExercisesTableTableTableManager(
    _$ZunoDatabase db,
    $ExercisesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> primaryMuscle = const Value.absent(),
                Value<String> secondaryMusclesJson = const Value.absent(),
                Value<String> equipment = const Value.absent(),
                Value<String> movementType = const Value.absent(),
                Value<int> defaultRepMin = const Value.absent(),
                Value<int> defaultRepMax = const Value.absent(),
                Value<double> loadIncrementKg = const Value.absent(),
                Value<String> cuesJson = const Value.absent(),
                Value<String> commonMistakesJson = const Value.absent(),
                Value<bool> isMostKnown = const Value.absent(),
                Value<bool> isBestPick = const Value.absent(),
                Value<String> evidenceNote = const Value.absent(),
                Value<String> traditionalNote = const Value.absent(),
                Value<String> swapSlugsJson = const Value.absent(),
                Value<String?> animationAssetKey = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesTableCompanion(
                id: id,
                slug: slug,
                name: name,
                primaryMuscle: primaryMuscle,
                secondaryMusclesJson: secondaryMusclesJson,
                equipment: equipment,
                movementType: movementType,
                defaultRepMin: defaultRepMin,
                defaultRepMax: defaultRepMax,
                loadIncrementKg: loadIncrementKg,
                cuesJson: cuesJson,
                commonMistakesJson: commonMistakesJson,
                isMostKnown: isMostKnown,
                isBestPick: isBestPick,
                evidenceNote: evidenceNote,
                traditionalNote: traditionalNote,
                swapSlugsJson: swapSlugsJson,
                animationAssetKey: animationAssetKey,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String slug,
                required String name,
                required String primaryMuscle,
                Value<String> secondaryMusclesJson = const Value.absent(),
                required String equipment,
                required String movementType,
                Value<int> defaultRepMin = const Value.absent(),
                Value<int> defaultRepMax = const Value.absent(),
                Value<double> loadIncrementKg = const Value.absent(),
                Value<String> cuesJson = const Value.absent(),
                Value<String> commonMistakesJson = const Value.absent(),
                Value<bool> isMostKnown = const Value.absent(),
                Value<bool> isBestPick = const Value.absent(),
                Value<String> evidenceNote = const Value.absent(),
                Value<String> traditionalNote = const Value.absent(),
                Value<String> swapSlugsJson = const Value.absent(),
                Value<String?> animationAssetKey = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesTableCompanion.insert(
                id: id,
                slug: slug,
                name: name,
                primaryMuscle: primaryMuscle,
                secondaryMusclesJson: secondaryMusclesJson,
                equipment: equipment,
                movementType: movementType,
                defaultRepMin: defaultRepMin,
                defaultRepMax: defaultRepMax,
                loadIncrementKg: loadIncrementKg,
                cuesJson: cuesJson,
                commonMistakesJson: commonMistakesJson,
                isMostKnown: isMostKnown,
                isBestPick: isBestPick,
                evidenceNote: evidenceNote,
                traditionalNote: traditionalNote,
                swapSlugsJson: swapSlugsJson,
                animationAssetKey: animationAssetKey,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExercisesTableTable, ExercisesTableData>(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $ExercisesTableTable,
                    ExercisesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExercisesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $ExercisesTableTable,
      ExercisesTableData,
      $$ExercisesTableTableFilterComposer,
      $$ExercisesTableTableOrderingComposer,
      $$ExercisesTableTableAnnotationComposer,
      $$ExercisesTableTableCreateCompanionBuilder,
      $$ExercisesTableTableUpdateCompanionBuilder,
      (
        ExercisesTableData,
        BaseReferences<
          _$ZunoDatabase,
          $ExercisesTableTable,
          ExercisesTableData
        >,
      ),
      ExercisesTableData,
      PrefetchHooks Function()
    >;
typedef $$PlansTableTableCreateCompanionBuilder = PlansTableCompanion Function({
  required String id,
  required String userId,
  required String name,
  required String splitType,
  Value<bool> isActive,
  Value<int> daysPerWeek,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});
typedef $$PlansTableTableUpdateCompanionBuilder = PlansTableCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> name,
  Value<String> splitType,
  Value<bool> isActive,
  Value<int> daysPerWeek,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});

class $$PlansTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $PlansTableTable> {
  $$PlansTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get splitType => $composableBuilder(
    column: $table.splitType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlansTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $PlansTableTable> {
  $$PlansTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get splitType => $composableBuilder(
    column: $table.splitType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlansTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $PlansTableTable> {
  $$PlansTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get splitType =>
      $composableBuilder(column: $table.splitType, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$PlansTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $PlansTableTable,
          PlansTableData,
          $$PlansTableTableFilterComposer,
          $$PlansTableTableOrderingComposer,
          $$PlansTableTableAnnotationComposer,
          $$PlansTableTableCreateCompanionBuilder,
          $$PlansTableTableUpdateCompanionBuilder,
          (
            PlansTableData,
            BaseReferences<_$ZunoDatabase, $PlansTableTable, PlansTableData>,
          ),
          PlansTableData,
          PrefetchHooks Function()
        > {
  $$PlansTableTableTableManager(_$ZunoDatabase db, $PlansTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlansTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlansTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlansTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> splitType = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> daysPerWeek = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlansTableCompanion(
                id: id,
                userId: userId,
                name: name,
                splitType: splitType,
                isActive: isActive,
                daysPerWeek: daysPerWeek,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String name,
                required String splitType,
                Value<bool> isActive = const Value.absent(),
                Value<int> daysPerWeek = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlansTableCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                splitType: splitType,
                isActive: isActive,
                daysPerWeek: daysPerWeek,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlansTableTable, PlansTableData>(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $PlansTableTable,
                    PlansTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlansTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $PlansTableTable,
      PlansTableData,
      $$PlansTableTableFilterComposer,
      $$PlansTableTableOrderingComposer,
      $$PlansTableTableAnnotationComposer,
      $$PlansTableTableCreateCompanionBuilder,
      $$PlansTableTableUpdateCompanionBuilder,
      (
        PlansTableData,
        BaseReferences<_$ZunoDatabase, $PlansTableTable, PlansTableData>,
      ),
      PlansTableData,
      PrefetchHooks Function()
    >;
typedef $$PlanDaysTableTableCreateCompanionBuilder =
    PlanDaysTableCompanion Function({
      required String id,
      required String userId,
      required String planId,
      required String name,
      Value<String> sessionType,
      Value<int?> weekday,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PlanDaysTableTableUpdateCompanionBuilder =
    PlanDaysTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> planId,
      Value<String> name,
      Value<String> sessionType,
      Value<int?> weekday,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$PlanDaysTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $PlanDaysTableTable> {
  $$PlanDaysTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlanDaysTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $PlanDaysTableTable> {
  $$PlanDaysTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlanDaysTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $PlanDaysTableTable> {
  $$PlanDaysTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get planId =>
      $composableBuilder(column: $table.planId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$PlanDaysTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $PlanDaysTableTable,
          PlanDaysTableData,
          $$PlanDaysTableTableFilterComposer,
          $$PlanDaysTableTableOrderingComposer,
          $$PlanDaysTableTableAnnotationComposer,
          $$PlanDaysTableTableCreateCompanionBuilder,
          $$PlanDaysTableTableUpdateCompanionBuilder,
          (
            PlanDaysTableData,
            BaseReferences<
              _$ZunoDatabase,
              $PlanDaysTableTable,
              PlanDaysTableData
            >,
          ),
          PlanDaysTableData,
          PrefetchHooks Function()
        > {
  $$PlanDaysTableTableTableManager(_$ZunoDatabase db, $PlanDaysTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanDaysTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanDaysTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanDaysTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> sessionType = const Value.absent(),
                Value<int?> weekday = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanDaysTableCompanion(
                id: id,
                userId: userId,
                planId: planId,
                name: name,
                sessionType: sessionType,
                weekday: weekday,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String planId,
                required String name,
                Value<String> sessionType = const Value.absent(),
                Value<int?> weekday = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanDaysTableCompanion.insert(
                id: id,
                userId: userId,
                planId: planId,
                name: name,
                sessionType: sessionType,
                weekday: weekday,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlanDaysTableTable, PlanDaysTableData>(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $PlanDaysTableTable,
                    PlanDaysTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlanDaysTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $PlanDaysTableTable,
      PlanDaysTableData,
      $$PlanDaysTableTableFilterComposer,
      $$PlanDaysTableTableOrderingComposer,
      $$PlanDaysTableTableAnnotationComposer,
      $$PlanDaysTableTableCreateCompanionBuilder,
      $$PlanDaysTableTableUpdateCompanionBuilder,
      (
        PlanDaysTableData,
        BaseReferences<_$ZunoDatabase, $PlanDaysTableTable, PlanDaysTableData>,
      ),
      PlanDaysTableData,
      PrefetchHooks Function()
    >;
typedef $$PlanExercisesTableTableCreateCompanionBuilder =
    PlanExercisesTableCompanion Function({
      required String id,
      required String userId,
      required String planDayId,
      required String exerciseSlug,
      Value<int> sortOrder,
      Value<int> targetSets,
      Value<int> targetRepMin,
      Value<int> targetRepMax,
      Value<int> restSec,
      Value<double?> plateWeightOverrideKg,
      Value<String?> supersetGroup,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PlanExercisesTableTableUpdateCompanionBuilder =
    PlanExercisesTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> planDayId,
      Value<String> exerciseSlug,
      Value<int> sortOrder,
      Value<int> targetSets,
      Value<int> targetRepMin,
      Value<int> targetRepMax,
      Value<int> restSec,
      Value<double?> plateWeightOverrideKg,
      Value<String?> supersetGroup,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$PlanExercisesTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $PlanExercisesTableTable> {
  $$PlanExercisesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planDayId => $composableBuilder(
    column: $table.planDayId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseSlug => $composableBuilder(
    column: $table.exerciseSlug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetRepMin => $composableBuilder(
    column: $table.targetRepMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetRepMax => $composableBuilder(
    column: $table.targetRepMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSec => $composableBuilder(
    column: $table.restSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get plateWeightOverrideKg => $composableBuilder(
    column: $table.plateWeightOverrideKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlanExercisesTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $PlanExercisesTableTable> {
  $$PlanExercisesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planDayId => $composableBuilder(
    column: $table.planDayId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseSlug => $composableBuilder(
    column: $table.exerciseSlug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetRepMin => $composableBuilder(
    column: $table.targetRepMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetRepMax => $composableBuilder(
    column: $table.targetRepMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSec => $composableBuilder(
    column: $table.restSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get plateWeightOverrideKg => $composableBuilder(
    column: $table.plateWeightOverrideKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlanExercisesTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $PlanExercisesTableTable> {
  $$PlanExercisesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get planDayId =>
      $composableBuilder(column: $table.planDayId, builder: (column) => column);

  GeneratedColumn<String> get exerciseSlug => $composableBuilder(
    column: $table.exerciseSlug,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetRepMin => $composableBuilder(
    column: $table.targetRepMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetRepMax => $composableBuilder(
    column: $table.targetRepMax,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restSec =>
      $composableBuilder(column: $table.restSec, builder: (column) => column);

  GeneratedColumn<double> get plateWeightOverrideKg => $composableBuilder(
    column: $table.plateWeightOverrideKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$PlanExercisesTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $PlanExercisesTableTable,
          PlanExercisesTableData,
          $$PlanExercisesTableTableFilterComposer,
          $$PlanExercisesTableTableOrderingComposer,
          $$PlanExercisesTableTableAnnotationComposer,
          $$PlanExercisesTableTableCreateCompanionBuilder,
          $$PlanExercisesTableTableUpdateCompanionBuilder,
          (
            PlanExercisesTableData,
            BaseReferences<
              _$ZunoDatabase,
              $PlanExercisesTableTable,
              PlanExercisesTableData
            >,
          ),
          PlanExercisesTableData,
          PrefetchHooks Function()
        > {
  $$PlanExercisesTableTableTableManager(
    _$ZunoDatabase db,
    $PlanExercisesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanExercisesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanExercisesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanExercisesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> planDayId = const Value.absent(),
                Value<String> exerciseSlug = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> targetSets = const Value.absent(),
                Value<int> targetRepMin = const Value.absent(),
                Value<int> targetRepMax = const Value.absent(),
                Value<int> restSec = const Value.absent(),
                Value<double?> plateWeightOverrideKg = const Value.absent(),
                Value<String?> supersetGroup = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanExercisesTableCompanion(
                id: id,
                userId: userId,
                planDayId: planDayId,
                exerciseSlug: exerciseSlug,
                sortOrder: sortOrder,
                targetSets: targetSets,
                targetRepMin: targetRepMin,
                targetRepMax: targetRepMax,
                restSec: restSec,
                plateWeightOverrideKg: plateWeightOverrideKg,
                supersetGroup: supersetGroup,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String planDayId,
                required String exerciseSlug,
                Value<int> sortOrder = const Value.absent(),
                Value<int> targetSets = const Value.absent(),
                Value<int> targetRepMin = const Value.absent(),
                Value<int> targetRepMax = const Value.absent(),
                Value<int> restSec = const Value.absent(),
                Value<double?> plateWeightOverrideKg = const Value.absent(),
                Value<String?> supersetGroup = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanExercisesTableCompanion.insert(
                id: id,
                userId: userId,
                planDayId: planDayId,
                exerciseSlug: exerciseSlug,
                sortOrder: sortOrder,
                targetSets: targetSets,
                targetRepMin: targetRepMin,
                targetRepMax: targetRepMax,
                restSec: restSec,
                plateWeightOverrideKg: plateWeightOverrideKg,
                supersetGroup: supersetGroup,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlanExercisesTableTable, PlanExercisesTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$ZunoDatabase,
                    $PlanExercisesTableTable,
                    PlanExercisesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlanExercisesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $PlanExercisesTableTable,
      PlanExercisesTableData,
      $$PlanExercisesTableTableFilterComposer,
      $$PlanExercisesTableTableOrderingComposer,
      $$PlanExercisesTableTableAnnotationComposer,
      $$PlanExercisesTableTableCreateCompanionBuilder,
      $$PlanExercisesTableTableUpdateCompanionBuilder,
      (
        PlanExercisesTableData,
        BaseReferences<
          _$ZunoDatabase,
          $PlanExercisesTableTable,
          PlanExercisesTableData
        >,
      ),
      PlanExercisesTableData,
      PrefetchHooks Function()
    >;
typedef $$WorkoutSessionsTableTableCreateCompanionBuilder =
    WorkoutSessionsTableCompanion Function({
      required String id,
      required String userId,
      Value<String?> planId,
      Value<String?> planDayId,
      required String title,
      Value<String> sessionType,
      Value<String> status,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<int?> durationSec,
      Value<double> totalVolumeKg,
      Value<int> prCount,
      Value<int?> treadmillMinutes,
      Value<int?> treadmillKcal,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$WorkoutSessionsTableTableUpdateCompanionBuilder =
    WorkoutSessionsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String?> planId,
      Value<String?> planDayId,
      Value<String> title,
      Value<String> sessionType,
      Value<String> status,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<int?> durationSec,
      Value<double> totalVolumeKg,
      Value<int> prCount,
      Value<int?> treadmillMinutes,
      Value<int?> treadmillKcal,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$WorkoutSessionsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $WorkoutSessionsTableTable> {
  $$WorkoutSessionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planDayId => $composableBuilder(
    column: $table.planDayId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalVolumeKg => $composableBuilder(
    column: $table.totalVolumeKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prCount => $composableBuilder(
    column: $table.prCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get treadmillMinutes => $composableBuilder(
    column: $table.treadmillMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get treadmillKcal => $composableBuilder(
    column: $table.treadmillKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutSessionsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $WorkoutSessionsTableTable> {
  $$WorkoutSessionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planDayId => $composableBuilder(
    column: $table.planDayId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalVolumeKg => $composableBuilder(
    column: $table.totalVolumeKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prCount => $composableBuilder(
    column: $table.prCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get treadmillMinutes => $composableBuilder(
    column: $table.treadmillMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get treadmillKcal => $composableBuilder(
    column: $table.treadmillKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutSessionsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $WorkoutSessionsTableTable> {
  $$WorkoutSessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get planId =>
      $composableBuilder(column: $table.planId, builder: (column) => column);

  GeneratedColumn<String> get planDayId =>
      $composableBuilder(column: $table.planDayId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalVolumeKg => $composableBuilder(
    column: $table.totalVolumeKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get prCount =>
      $composableBuilder(column: $table.prCount, builder: (column) => column);

  GeneratedColumn<int> get treadmillMinutes => $composableBuilder(
    column: $table.treadmillMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get treadmillKcal => $composableBuilder(
    column: $table.treadmillKcal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$WorkoutSessionsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $WorkoutSessionsTableTable,
          WorkoutSessionsTableData,
          $$WorkoutSessionsTableTableFilterComposer,
          $$WorkoutSessionsTableTableOrderingComposer,
          $$WorkoutSessionsTableTableAnnotationComposer,
          $$WorkoutSessionsTableTableCreateCompanionBuilder,
          $$WorkoutSessionsTableTableUpdateCompanionBuilder,
          (
            WorkoutSessionsTableData,
            BaseReferences<
              _$ZunoDatabase,
              $WorkoutSessionsTableTable,
              WorkoutSessionsTableData
            >,
          ),
          WorkoutSessionsTableData,
          PrefetchHooks Function()
        > {
  $$WorkoutSessionsTableTableTableManager(
    _$ZunoDatabase db,
    $WorkoutSessionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSessionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSessionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$WorkoutSessionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> planId = const Value.absent(),
                Value<String?> planDayId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> sessionType = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<double> totalVolumeKg = const Value.absent(),
                Value<int> prCount = const Value.absent(),
                Value<int?> treadmillMinutes = const Value.absent(),
                Value<int?> treadmillKcal = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsTableCompanion(
                id: id,
                userId: userId,
                planId: planId,
                planDayId: planDayId,
                title: title,
                sessionType: sessionType,
                status: status,
                startedAt: startedAt,
                endedAt: endedAt,
                durationSec: durationSec,
                totalVolumeKg: totalVolumeKg,
                prCount: prCount,
                treadmillMinutes: treadmillMinutes,
                treadmillKcal: treadmillKcal,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> planId = const Value.absent(),
                Value<String?> planDayId = const Value.absent(),
                required String title,
                Value<String> sessionType = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<double> totalVolumeKg = const Value.absent(),
                Value<int> prCount = const Value.absent(),
                Value<int?> treadmillMinutes = const Value.absent(),
                Value<int?> treadmillKcal = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsTableCompanion.insert(
                id: id,
                userId: userId,
                planId: planId,
                planDayId: planDayId,
                title: title,
                sessionType: sessionType,
                status: status,
                startedAt: startedAt,
                endedAt: endedAt,
                durationSec: durationSec,
                totalVolumeKg: totalVolumeKg,
                prCount: prCount,
                treadmillMinutes: treadmillMinutes,
                treadmillKcal: treadmillKcal,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $WorkoutSessionsTableTable,
                    WorkoutSessionsTableData
                  >(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $WorkoutSessionsTableTable,
                    WorkoutSessionsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutSessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $WorkoutSessionsTableTable,
      WorkoutSessionsTableData,
      $$WorkoutSessionsTableTableFilterComposer,
      $$WorkoutSessionsTableTableOrderingComposer,
      $$WorkoutSessionsTableTableAnnotationComposer,
      $$WorkoutSessionsTableTableCreateCompanionBuilder,
      $$WorkoutSessionsTableTableUpdateCompanionBuilder,
      (
        WorkoutSessionsTableData,
        BaseReferences<
          _$ZunoDatabase,
          $WorkoutSessionsTableTable,
          WorkoutSessionsTableData
        >,
      ),
      WorkoutSessionsTableData,
      PrefetchHooks Function()
    >;
typedef $$SessionExercisesTableTableCreateCompanionBuilder =
    SessionExercisesTableCompanion Function({
      required String id,
      required String userId,
      required String sessionId,
      required String exerciseSlug,
      required String exerciseNameSnapshot,
      Value<String> status,
      Value<int> sortOrder,
      Value<int> targetSets,
      Value<int> targetRepMin,
      Value<int> targetRepMax,
      Value<int> restSec,
      Value<double?> plateWeightOverrideKg,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$SessionExercisesTableTableUpdateCompanionBuilder =
    SessionExercisesTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> sessionId,
      Value<String> exerciseSlug,
      Value<String> exerciseNameSnapshot,
      Value<String> status,
      Value<int> sortOrder,
      Value<int> targetSets,
      Value<int> targetRepMin,
      Value<int> targetRepMax,
      Value<int> restSec,
      Value<double?> plateWeightOverrideKg,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$SessionExercisesTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $SessionExercisesTableTable> {
  $$SessionExercisesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseSlug => $composableBuilder(
    column: $table.exerciseSlug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseNameSnapshot => $composableBuilder(
    column: $table.exerciseNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetRepMin => $composableBuilder(
    column: $table.targetRepMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetRepMax => $composableBuilder(
    column: $table.targetRepMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSec => $composableBuilder(
    column: $table.restSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get plateWeightOverrideKg => $composableBuilder(
    column: $table.plateWeightOverrideKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SessionExercisesTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $SessionExercisesTableTable> {
  $$SessionExercisesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseSlug => $composableBuilder(
    column: $table.exerciseSlug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseNameSnapshot => $composableBuilder(
    column: $table.exerciseNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetRepMin => $composableBuilder(
    column: $table.targetRepMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetRepMax => $composableBuilder(
    column: $table.targetRepMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSec => $composableBuilder(
    column: $table.restSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get plateWeightOverrideKg => $composableBuilder(
    column: $table.plateWeightOverrideKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionExercisesTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $SessionExercisesTableTable> {
  $$SessionExercisesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get exerciseSlug => $composableBuilder(
    column: $table.exerciseSlug,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exerciseNameSnapshot => $composableBuilder(
    column: $table.exerciseNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetRepMin => $composableBuilder(
    column: $table.targetRepMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetRepMax => $composableBuilder(
    column: $table.targetRepMax,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restSec =>
      $composableBuilder(column: $table.restSec, builder: (column) => column);

  GeneratedColumn<double> get plateWeightOverrideKg => $composableBuilder(
    column: $table.plateWeightOverrideKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$SessionExercisesTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $SessionExercisesTableTable,
          SessionExercisesTableData,
          $$SessionExercisesTableTableFilterComposer,
          $$SessionExercisesTableTableOrderingComposer,
          $$SessionExercisesTableTableAnnotationComposer,
          $$SessionExercisesTableTableCreateCompanionBuilder,
          $$SessionExercisesTableTableUpdateCompanionBuilder,
          (
            SessionExercisesTableData,
            BaseReferences<
              _$ZunoDatabase,
              $SessionExercisesTableTable,
              SessionExercisesTableData
            >,
          ),
          SessionExercisesTableData,
          PrefetchHooks Function()
        > {
  $$SessionExercisesTableTableTableManager(
    _$ZunoDatabase db,
    $SessionExercisesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionExercisesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SessionExercisesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SessionExercisesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseSlug = const Value.absent(),
                Value<String> exerciseNameSnapshot = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> targetSets = const Value.absent(),
                Value<int> targetRepMin = const Value.absent(),
                Value<int> targetRepMax = const Value.absent(),
                Value<int> restSec = const Value.absent(),
                Value<double?> plateWeightOverrideKg = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionExercisesTableCompanion(
                id: id,
                userId: userId,
                sessionId: sessionId,
                exerciseSlug: exerciseSlug,
                exerciseNameSnapshot: exerciseNameSnapshot,
                status: status,
                sortOrder: sortOrder,
                targetSets: targetSets,
                targetRepMin: targetRepMin,
                targetRepMax: targetRepMax,
                restSec: restSec,
                plateWeightOverrideKg: plateWeightOverrideKg,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String sessionId,
                required String exerciseSlug,
                required String exerciseNameSnapshot,
                Value<String> status = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> targetSets = const Value.absent(),
                Value<int> targetRepMin = const Value.absent(),
                Value<int> targetRepMax = const Value.absent(),
                Value<int> restSec = const Value.absent(),
                Value<double?> plateWeightOverrideKg = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionExercisesTableCompanion.insert(
                id: id,
                userId: userId,
                sessionId: sessionId,
                exerciseSlug: exerciseSlug,
                exerciseNameSnapshot: exerciseNameSnapshot,
                status: status,
                sortOrder: sortOrder,
                targetSets: targetSets,
                targetRepMin: targetRepMin,
                targetRepMax: targetRepMax,
                restSec: restSec,
                plateWeightOverrideKg: plateWeightOverrideKg,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $SessionExercisesTableTable,
                    SessionExercisesTableData
                  >(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $SessionExercisesTableTable,
                    SessionExercisesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SessionExercisesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $SessionExercisesTableTable,
      SessionExercisesTableData,
      $$SessionExercisesTableTableFilterComposer,
      $$SessionExercisesTableTableOrderingComposer,
      $$SessionExercisesTableTableAnnotationComposer,
      $$SessionExercisesTableTableCreateCompanionBuilder,
      $$SessionExercisesTableTableUpdateCompanionBuilder,
      (
        SessionExercisesTableData,
        BaseReferences<
          _$ZunoDatabase,
          $SessionExercisesTableTable,
          SessionExercisesTableData
        >,
      ),
      SessionExercisesTableData,
      PrefetchHooks Function()
    >;
typedef $$SetsTableTableCreateCompanionBuilder = SetsTableCompanion Function({
  required String id,
  required String userId,
  required String sessionExerciseId,
  required int setNumber,
  required double weightKg,
  Value<String> displayUnit,
  required int reps,
  Value<int?> rir,
  Value<bool> formBroke,
  Value<bool> isWarmup,
  Value<bool> isPr,
  Value<DateTime> completedAt,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});
typedef $$SetsTableTableUpdateCompanionBuilder = SetsTableCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> sessionExerciseId,
  Value<int> setNumber,
  Value<double> weightKg,
  Value<String> displayUnit,
  Value<int> reps,
  Value<int?> rir,
  Value<bool> formBroke,
  Value<bool> isWarmup,
  Value<bool> isPr,
  Value<DateTime> completedAt,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});

class $$SetsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $SetsTableTable> {
  $$SetsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionExerciseId => $composableBuilder(
    column: $table.sessionExerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayUnit => $composableBuilder(
    column: $table.displayUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rir => $composableBuilder(
    column: $table.rir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get formBroke => $composableBuilder(
    column: $table.formBroke,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isWarmup => $composableBuilder(
    column: $table.isWarmup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPr => $composableBuilder(
    column: $table.isPr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SetsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $SetsTableTable> {
  $$SetsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionExerciseId => $composableBuilder(
    column: $table.sessionExerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayUnit => $composableBuilder(
    column: $table.displayUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rir => $composableBuilder(
    column: $table.rir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get formBroke => $composableBuilder(
    column: $table.formBroke,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isWarmup => $composableBuilder(
    column: $table.isWarmup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPr => $composableBuilder(
    column: $table.isPr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SetsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $SetsTableTable> {
  $$SetsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get sessionExerciseId => $composableBuilder(
    column: $table.sessionExerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get setNumber =>
      $composableBuilder(column: $table.setNumber, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<String> get displayUnit => $composableBuilder(
    column: $table.displayUnit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get rir =>
      $composableBuilder(column: $table.rir, builder: (column) => column);

  GeneratedColumn<bool> get formBroke =>
      $composableBuilder(column: $table.formBroke, builder: (column) => column);

  GeneratedColumn<bool> get isWarmup =>
      $composableBuilder(column: $table.isWarmup, builder: (column) => column);

  GeneratedColumn<bool> get isPr =>
      $composableBuilder(column: $table.isPr, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$SetsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $SetsTableTable,
          SetsTableData,
          $$SetsTableTableFilterComposer,
          $$SetsTableTableOrderingComposer,
          $$SetsTableTableAnnotationComposer,
          $$SetsTableTableCreateCompanionBuilder,
          $$SetsTableTableUpdateCompanionBuilder,
          (
            SetsTableData,
            BaseReferences<_$ZunoDatabase, $SetsTableTable, SetsTableData>,
          ),
          SetsTableData,
          PrefetchHooks Function()
        > {
  $$SetsTableTableTableManager(_$ZunoDatabase db, $SetsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SetsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SetsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SetsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> sessionExerciseId = const Value.absent(),
                Value<int> setNumber = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<String> displayUnit = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<int?> rir = const Value.absent(),
                Value<bool> formBroke = const Value.absent(),
                Value<bool> isWarmup = const Value.absent(),
                Value<bool> isPr = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetsTableCompanion(
                id: id,
                userId: userId,
                sessionExerciseId: sessionExerciseId,
                setNumber: setNumber,
                weightKg: weightKg,
                displayUnit: displayUnit,
                reps: reps,
                rir: rir,
                formBroke: formBroke,
                isWarmup: isWarmup,
                isPr: isPr,
                completedAt: completedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String sessionExerciseId,
                required int setNumber,
                required double weightKg,
                Value<String> displayUnit = const Value.absent(),
                required int reps,
                Value<int?> rir = const Value.absent(),
                Value<bool> formBroke = const Value.absent(),
                Value<bool> isWarmup = const Value.absent(),
                Value<bool> isPr = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetsTableCompanion.insert(
                id: id,
                userId: userId,
                sessionExerciseId: sessionExerciseId,
                setNumber: setNumber,
                weightKg: weightKg,
                displayUnit: displayUnit,
                reps: reps,
                rir: rir,
                formBroke: formBroke,
                isWarmup: isWarmup,
                isPr: isPr,
                completedAt: completedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SetsTableTable, SetsTableData>(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $SetsTableTable,
                    SetsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SetsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $SetsTableTable,
      SetsTableData,
      $$SetsTableTableFilterComposer,
      $$SetsTableTableOrderingComposer,
      $$SetsTableTableAnnotationComposer,
      $$SetsTableTableCreateCompanionBuilder,
      $$SetsTableTableUpdateCompanionBuilder,
      (
        SetsTableData,
        BaseReferences<_$ZunoDatabase, $SetsTableTable, SetsTableData>,
      ),
      SetsTableData,
      PrefetchHooks Function()
    >;
typedef $$FoodsTableTableCreateCompanionBuilder = FoodsTableCompanion Function({
  required String id,
  required String source,
  Value<String?> externalId,
  Value<String?> barcode,
  required String name,
  Value<String> cookingMethod,
  required double kcalPer100g,
  required double proteinPer100g,
  required double carbsPer100g,
  required double fatPer100g,
  Value<double> fiberPer100g,
  Value<double> sodiumMgPer100g,
  Value<String> householdMeasuresJson,
  Value<bool> isFavorite,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});
typedef $$FoodsTableTableUpdateCompanionBuilder = FoodsTableCompanion Function({
  Value<String> id,
  Value<String> source,
  Value<String?> externalId,
  Value<String?> barcode,
  Value<String> name,
  Value<String> cookingMethod,
  Value<double> kcalPer100g,
  Value<double> proteinPer100g,
  Value<double> carbsPer100g,
  Value<double> fatPer100g,
  Value<double> fiberPer100g,
  Value<double> sodiumMgPer100g,
  Value<String> householdMeasuresJson,
  Value<bool> isFavorite,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});

class $$FoodsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $FoodsTableTable> {
  $$FoodsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cookingMethod => $composableBuilder(
    column: $table.cookingMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sodiumMgPer100g => $composableBuilder(
    column: $table.sodiumMgPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get householdMeasuresJson => $composableBuilder(
    column: $table.householdMeasuresJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FoodsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $FoodsTableTable> {
  $$FoodsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cookingMethod => $composableBuilder(
    column: $table.cookingMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sodiumMgPer100g => $composableBuilder(
    column: $table.sodiumMgPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get householdMeasuresJson => $composableBuilder(
    column: $table.householdMeasuresJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $FoodsTableTable> {
  $$FoodsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get cookingMethod => $composableBuilder(
    column: $table.cookingMethod,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sodiumMgPer100g => $composableBuilder(
    column: $table.sodiumMgPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<String> get householdMeasuresJson => $composableBuilder(
    column: $table.householdMeasuresJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$FoodsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $FoodsTableTable,
          FoodsTableData,
          $$FoodsTableTableFilterComposer,
          $$FoodsTableTableOrderingComposer,
          $$FoodsTableTableAnnotationComposer,
          $$FoodsTableTableCreateCompanionBuilder,
          $$FoodsTableTableUpdateCompanionBuilder,
          (
            FoodsTableData,
            BaseReferences<_$ZunoDatabase, $FoodsTableTable, FoodsTableData>,
          ),
          FoodsTableData,
          PrefetchHooks Function()
        > {
  $$FoodsTableTableTableManager(_$ZunoDatabase db, $FoodsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> externalId = const Value.absent(),
                Value<String?> barcode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> cookingMethod = const Value.absent(),
                Value<double> kcalPer100g = const Value.absent(),
                Value<double> proteinPer100g = const Value.absent(),
                Value<double> carbsPer100g = const Value.absent(),
                Value<double> fatPer100g = const Value.absent(),
                Value<double> fiberPer100g = const Value.absent(),
                Value<double> sodiumMgPer100g = const Value.absent(),
                Value<String> householdMeasuresJson = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodsTableCompanion(
                id: id,
                source: source,
                externalId: externalId,
                barcode: barcode,
                name: name,
                cookingMethod: cookingMethod,
                kcalPer100g: kcalPer100g,
                proteinPer100g: proteinPer100g,
                carbsPer100g: carbsPer100g,
                fatPer100g: fatPer100g,
                fiberPer100g: fiberPer100g,
                sodiumMgPer100g: sodiumMgPer100g,
                householdMeasuresJson: householdMeasuresJson,
                isFavorite: isFavorite,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String source,
                Value<String?> externalId = const Value.absent(),
                Value<String?> barcode = const Value.absent(),
                required String name,
                Value<String> cookingMethod = const Value.absent(),
                required double kcalPer100g,
                required double proteinPer100g,
                required double carbsPer100g,
                required double fatPer100g,
                Value<double> fiberPer100g = const Value.absent(),
                Value<double> sodiumMgPer100g = const Value.absent(),
                Value<String> householdMeasuresJson = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodsTableCompanion.insert(
                id: id,
                source: source,
                externalId: externalId,
                barcode: barcode,
                name: name,
                cookingMethod: cookingMethod,
                kcalPer100g: kcalPer100g,
                proteinPer100g: proteinPer100g,
                carbsPer100g: carbsPer100g,
                fatPer100g: fatPer100g,
                fiberPer100g: fiberPer100g,
                sodiumMgPer100g: sodiumMgPer100g,
                householdMeasuresJson: householdMeasuresJson,
                isFavorite: isFavorite,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodsTableTable, FoodsTableData>(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $FoodsTableTable,
                    FoodsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FoodsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $FoodsTableTable,
      FoodsTableData,
      $$FoodsTableTableFilterComposer,
      $$FoodsTableTableOrderingComposer,
      $$FoodsTableTableAnnotationComposer,
      $$FoodsTableTableCreateCompanionBuilder,
      $$FoodsTableTableUpdateCompanionBuilder,
      (
        FoodsTableData,
        BaseReferences<_$ZunoDatabase, $FoodsTableTable, FoodsTableData>,
      ),
      FoodsTableData,
      PrefetchHooks Function()
    >;
typedef $$CustomFoodsTableTableCreateCompanionBuilder =
    CustomFoodsTableCompanion Function({
      required String id,
      required String userId,
      required String name,
      Value<String> cookingMethod,
      required double kcalPer100g,
      Value<double> proteinPer100g,
      Value<double> carbsPer100g,
      Value<double> fatPer100g,
      Value<double> fiberPer100g,
      Value<double> sodiumMgPer100g,
      Value<double> servingGrams,
      Value<String> servingLabel,
      Value<bool> isRecipe,
      Value<String> ingredientsJson,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$CustomFoodsTableTableUpdateCompanionBuilder =
    CustomFoodsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> name,
      Value<String> cookingMethod,
      Value<double> kcalPer100g,
      Value<double> proteinPer100g,
      Value<double> carbsPer100g,
      Value<double> fatPer100g,
      Value<double> fiberPer100g,
      Value<double> sodiumMgPer100g,
      Value<double> servingGrams,
      Value<String> servingLabel,
      Value<bool> isRecipe,
      Value<String> ingredientsJson,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$CustomFoodsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $CustomFoodsTableTable> {
  $$CustomFoodsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cookingMethod => $composableBuilder(
    column: $table.cookingMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sodiumMgPer100g => $composableBuilder(
    column: $table.sodiumMgPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get servingGrams => $composableBuilder(
    column: $table.servingGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRecipe => $composableBuilder(
    column: $table.isRecipe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomFoodsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $CustomFoodsTableTable> {
  $$CustomFoodsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cookingMethod => $composableBuilder(
    column: $table.cookingMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sodiumMgPer100g => $composableBuilder(
    column: $table.sodiumMgPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get servingGrams => $composableBuilder(
    column: $table.servingGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRecipe => $composableBuilder(
    column: $table.isRecipe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomFoodsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $CustomFoodsTableTable> {
  $$CustomFoodsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get cookingMethod => $composableBuilder(
    column: $table.cookingMethod,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kcalPer100g => $composableBuilder(
    column: $table.kcalPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinPer100g => $composableBuilder(
    column: $table.proteinPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get carbsPer100g => $composableBuilder(
    column: $table.carbsPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatPer100g => $composableBuilder(
    column: $table.fatPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fiberPer100g => $composableBuilder(
    column: $table.fiberPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sodiumMgPer100g => $composableBuilder(
    column: $table.sodiumMgPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get servingGrams => $composableBuilder(
    column: $table.servingGrams,
    builder: (column) => column,
  );

  GeneratedColumn<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRecipe =>
      $composableBuilder(column: $table.isRecipe, builder: (column) => column);

  GeneratedColumn<String> get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$CustomFoodsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $CustomFoodsTableTable,
          CustomFoodsTableData,
          $$CustomFoodsTableTableFilterComposer,
          $$CustomFoodsTableTableOrderingComposer,
          $$CustomFoodsTableTableAnnotationComposer,
          $$CustomFoodsTableTableCreateCompanionBuilder,
          $$CustomFoodsTableTableUpdateCompanionBuilder,
          (
            CustomFoodsTableData,
            BaseReferences<
              _$ZunoDatabase,
              $CustomFoodsTableTable,
              CustomFoodsTableData
            >,
          ),
          CustomFoodsTableData,
          PrefetchHooks Function()
        > {
  $$CustomFoodsTableTableTableManager(
    _$ZunoDatabase db,
    $CustomFoodsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomFoodsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomFoodsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomFoodsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> cookingMethod = const Value.absent(),
                Value<double> kcalPer100g = const Value.absent(),
                Value<double> proteinPer100g = const Value.absent(),
                Value<double> carbsPer100g = const Value.absent(),
                Value<double> fatPer100g = const Value.absent(),
                Value<double> fiberPer100g = const Value.absent(),
                Value<double> sodiumMgPer100g = const Value.absent(),
                Value<double> servingGrams = const Value.absent(),
                Value<String> servingLabel = const Value.absent(),
                Value<bool> isRecipe = const Value.absent(),
                Value<String> ingredientsJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomFoodsTableCompanion(
                id: id,
                userId: userId,
                name: name,
                cookingMethod: cookingMethod,
                kcalPer100g: kcalPer100g,
                proteinPer100g: proteinPer100g,
                carbsPer100g: carbsPer100g,
                fatPer100g: fatPer100g,
                fiberPer100g: fiberPer100g,
                sodiumMgPer100g: sodiumMgPer100g,
                servingGrams: servingGrams,
                servingLabel: servingLabel,
                isRecipe: isRecipe,
                ingredientsJson: ingredientsJson,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String name,
                Value<String> cookingMethod = const Value.absent(),
                required double kcalPer100g,
                Value<double> proteinPer100g = const Value.absent(),
                Value<double> carbsPer100g = const Value.absent(),
                Value<double> fatPer100g = const Value.absent(),
                Value<double> fiberPer100g = const Value.absent(),
                Value<double> sodiumMgPer100g = const Value.absent(),
                Value<double> servingGrams = const Value.absent(),
                Value<String> servingLabel = const Value.absent(),
                Value<bool> isRecipe = const Value.absent(),
                Value<String> ingredientsJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomFoodsTableCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                cookingMethod: cookingMethod,
                kcalPer100g: kcalPer100g,
                proteinPer100g: proteinPer100g,
                carbsPer100g: carbsPer100g,
                fatPer100g: fatPer100g,
                fiberPer100g: fiberPer100g,
                sodiumMgPer100g: sodiumMgPer100g,
                servingGrams: servingGrams,
                servingLabel: servingLabel,
                isRecipe: isRecipe,
                ingredientsJson: ingredientsJson,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomFoodsTableTable, CustomFoodsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$ZunoDatabase,
                    $CustomFoodsTableTable,
                    CustomFoodsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomFoodsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $CustomFoodsTableTable,
      CustomFoodsTableData,
      $$CustomFoodsTableTableFilterComposer,
      $$CustomFoodsTableTableOrderingComposer,
      $$CustomFoodsTableTableAnnotationComposer,
      $$CustomFoodsTableTableCreateCompanionBuilder,
      $$CustomFoodsTableTableUpdateCompanionBuilder,
      (
        CustomFoodsTableData,
        BaseReferences<
          _$ZunoDatabase,
          $CustomFoodsTableTable,
          CustomFoodsTableData
        >,
      ),
      CustomFoodsTableData,
      PrefetchHooks Function()
    >;
typedef $$MealLogsTableTableCreateCompanionBuilder =
    MealLogsTableCompanion Function({
      required String id,
      required String userId,
      required String loggedOn,
      required String mealType,
      Value<bool> isPhotoEstimate,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$MealLogsTableTableUpdateCompanionBuilder =
    MealLogsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> loggedOn,
      Value<String> mealType,
      Value<bool> isPhotoEstimate,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$MealLogsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $MealLogsTableTable> {
  $$MealLogsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loggedOn => $composableBuilder(
    column: $table.loggedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPhotoEstimate => $composableBuilder(
    column: $table.isPhotoEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MealLogsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $MealLogsTableTable> {
  $$MealLogsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loggedOn => $composableBuilder(
    column: $table.loggedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPhotoEstimate => $composableBuilder(
    column: $table.isPhotoEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealLogsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $MealLogsTableTable> {
  $$MealLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get loggedOn =>
      $composableBuilder(column: $table.loggedOn, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<bool> get isPhotoEstimate => $composableBuilder(
    column: $table.isPhotoEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$MealLogsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $MealLogsTableTable,
          MealLogsTableData,
          $$MealLogsTableTableFilterComposer,
          $$MealLogsTableTableOrderingComposer,
          $$MealLogsTableTableAnnotationComposer,
          $$MealLogsTableTableCreateCompanionBuilder,
          $$MealLogsTableTableUpdateCompanionBuilder,
          (
            MealLogsTableData,
            BaseReferences<
              _$ZunoDatabase,
              $MealLogsTableTable,
              MealLogsTableData
            >,
          ),
          MealLogsTableData,
          PrefetchHooks Function()
        > {
  $$MealLogsTableTableTableManager(_$ZunoDatabase db, $MealLogsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealLogsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealLogsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> loggedOn = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<bool> isPhotoEstimate = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealLogsTableCompanion(
                id: id,
                userId: userId,
                loggedOn: loggedOn,
                mealType: mealType,
                isPhotoEstimate: isPhotoEstimate,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String loggedOn,
                required String mealType,
                Value<bool> isPhotoEstimate = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealLogsTableCompanion.insert(
                id: id,
                userId: userId,
                loggedOn: loggedOn,
                mealType: mealType,
                isPhotoEstimate: isPhotoEstimate,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealLogsTableTable, MealLogsTableData>(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $MealLogsTableTable,
                    MealLogsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MealLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $MealLogsTableTable,
      MealLogsTableData,
      $$MealLogsTableTableFilterComposer,
      $$MealLogsTableTableOrderingComposer,
      $$MealLogsTableTableAnnotationComposer,
      $$MealLogsTableTableCreateCompanionBuilder,
      $$MealLogsTableTableUpdateCompanionBuilder,
      (
        MealLogsTableData,
        BaseReferences<_$ZunoDatabase, $MealLogsTableTable, MealLogsTableData>,
      ),
      MealLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$MealItemsTableTableCreateCompanionBuilder =
    MealItemsTableCompanion Function({
      required String id,
      required String userId,
      required String mealLogId,
      Value<String?> foodId,
      Value<String?> customFoodId,
      required String foodNameSnapshot,
      required double grams,
      required double kcal,
      required double proteinG,
      required double carbsG,
      required double fatG,
      Value<double> fiberG,
      Value<double> sodiumMg,
      Value<String?> confidence,
      Value<bool> isEstimate,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$MealItemsTableTableUpdateCompanionBuilder =
    MealItemsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> mealLogId,
      Value<String?> foodId,
      Value<String?> customFoodId,
      Value<String> foodNameSnapshot,
      Value<double> grams,
      Value<double> kcal,
      Value<double> proteinG,
      Value<double> carbsG,
      Value<double> fatG,
      Value<double> fiberG,
      Value<double> sodiumMg,
      Value<String?> confidence,
      Value<bool> isEstimate,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$MealItemsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $MealItemsTableTable> {
  $$MealItemsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealLogId => $composableBuilder(
    column: $table.mealLogId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customFoodId => $composableBuilder(
    column: $table.customFoodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsG => $composableBuilder(
    column: $table.carbsG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiberG => $composableBuilder(
    column: $table.fiberG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sodiumMg => $composableBuilder(
    column: $table.sodiumMg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEstimate => $composableBuilder(
    column: $table.isEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MealItemsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $MealItemsTableTable> {
  $$MealItemsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealLogId => $composableBuilder(
    column: $table.mealLogId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customFoodId => $composableBuilder(
    column: $table.customFoodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsG => $composableBuilder(
    column: $table.carbsG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiberG => $composableBuilder(
    column: $table.fiberG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sodiumMg => $composableBuilder(
    column: $table.sodiumMg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEstimate => $composableBuilder(
    column: $table.isEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealItemsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $MealItemsTableTable> {
  $$MealItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get mealLogId =>
      $composableBuilder(column: $table.mealLogId, builder: (column) => column);

  GeneratedColumn<String> get foodId =>
      $composableBuilder(column: $table.foodId, builder: (column) => column);

  GeneratedColumn<String> get customFoodId => $composableBuilder(
    column: $table.customFoodId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get proteinG =>
      $composableBuilder(column: $table.proteinG, builder: (column) => column);

  GeneratedColumn<double> get carbsG =>
      $composableBuilder(column: $table.carbsG, builder: (column) => column);

  GeneratedColumn<double> get fatG =>
      $composableBuilder(column: $table.fatG, builder: (column) => column);

  GeneratedColumn<double> get fiberG =>
      $composableBuilder(column: $table.fiberG, builder: (column) => column);

  GeneratedColumn<double> get sodiumMg =>
      $composableBuilder(column: $table.sodiumMg, builder: (column) => column);

  GeneratedColumn<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEstimate => $composableBuilder(
    column: $table.isEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$MealItemsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $MealItemsTableTable,
          MealItemsTableData,
          $$MealItemsTableTableFilterComposer,
          $$MealItemsTableTableOrderingComposer,
          $$MealItemsTableTableAnnotationComposer,
          $$MealItemsTableTableCreateCompanionBuilder,
          $$MealItemsTableTableUpdateCompanionBuilder,
          (
            MealItemsTableData,
            BaseReferences<
              _$ZunoDatabase,
              $MealItemsTableTable,
              MealItemsTableData
            >,
          ),
          MealItemsTableData,
          PrefetchHooks Function()
        > {
  $$MealItemsTableTableTableManager(
    _$ZunoDatabase db,
    $MealItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealItemsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealItemsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealItemsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> mealLogId = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                Value<String?> customFoodId = const Value.absent(),
                Value<String> foodNameSnapshot = const Value.absent(),
                Value<double> grams = const Value.absent(),
                Value<double> kcal = const Value.absent(),
                Value<double> proteinG = const Value.absent(),
                Value<double> carbsG = const Value.absent(),
                Value<double> fatG = const Value.absent(),
                Value<double> fiberG = const Value.absent(),
                Value<double> sodiumMg = const Value.absent(),
                Value<String?> confidence = const Value.absent(),
                Value<bool> isEstimate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealItemsTableCompanion(
                id: id,
                userId: userId,
                mealLogId: mealLogId,
                foodId: foodId,
                customFoodId: customFoodId,
                foodNameSnapshot: foodNameSnapshot,
                grams: grams,
                kcal: kcal,
                proteinG: proteinG,
                carbsG: carbsG,
                fatG: fatG,
                fiberG: fiberG,
                sodiumMg: sodiumMg,
                confidence: confidence,
                isEstimate: isEstimate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String mealLogId,
                Value<String?> foodId = const Value.absent(),
                Value<String?> customFoodId = const Value.absent(),
                required String foodNameSnapshot,
                required double grams,
                required double kcal,
                required double proteinG,
                required double carbsG,
                required double fatG,
                Value<double> fiberG = const Value.absent(),
                Value<double> sodiumMg = const Value.absent(),
                Value<String?> confidence = const Value.absent(),
                Value<bool> isEstimate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealItemsTableCompanion.insert(
                id: id,
                userId: userId,
                mealLogId: mealLogId,
                foodId: foodId,
                customFoodId: customFoodId,
                foodNameSnapshot: foodNameSnapshot,
                grams: grams,
                kcal: kcal,
                proteinG: proteinG,
                carbsG: carbsG,
                fatG: fatG,
                fiberG: fiberG,
                sodiumMg: sodiumMg,
                confidence: confidence,
                isEstimate: isEstimate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealItemsTableTable, MealItemsTableData>(table),
                  BaseReferences<
                    _$ZunoDatabase,
                    $MealItemsTableTable,
                    MealItemsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MealItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $MealItemsTableTable,
      MealItemsTableData,
      $$MealItemsTableTableFilterComposer,
      $$MealItemsTableTableOrderingComposer,
      $$MealItemsTableTableAnnotationComposer,
      $$MealItemsTableTableCreateCompanionBuilder,
      $$MealItemsTableTableUpdateCompanionBuilder,
      (
        MealItemsTableData,
        BaseReferences<
          _$ZunoDatabase,
          $MealItemsTableTable,
          MealItemsTableData
        >,
      ),
      MealItemsTableData,
      PrefetchHooks Function()
    >;
typedef $$ChatThreadsTableTableCreateCompanionBuilder =
    ChatThreadsTableCompanion Function({
      required String id,
      required String userId,
      Value<String> title,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ChatThreadsTableTableUpdateCompanionBuilder =
    ChatThreadsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> title,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$ChatThreadsTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $ChatThreadsTableTable> {
  $$ChatThreadsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChatThreadsTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $ChatThreadsTableTable> {
  $$ChatThreadsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChatThreadsTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $ChatThreadsTableTable> {
  $$ChatThreadsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$ChatThreadsTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $ChatThreadsTableTable,
          ChatThreadsTableData,
          $$ChatThreadsTableTableFilterComposer,
          $$ChatThreadsTableTableOrderingComposer,
          $$ChatThreadsTableTableAnnotationComposer,
          $$ChatThreadsTableTableCreateCompanionBuilder,
          $$ChatThreadsTableTableUpdateCompanionBuilder,
          (
            ChatThreadsTableData,
            BaseReferences<
              _$ZunoDatabase,
              $ChatThreadsTableTable,
              ChatThreadsTableData
            >,
          ),
          ChatThreadsTableData,
          PrefetchHooks Function()
        > {
  $$ChatThreadsTableTableTableManager(
    _$ZunoDatabase db,
    $ChatThreadsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatThreadsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatThreadsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatThreadsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatThreadsTableCompanion(
                id: id,
                userId: userId,
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String> title = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatThreadsTableCompanion.insert(
                id: id,
                userId: userId,
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChatThreadsTableTable, ChatThreadsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$ZunoDatabase,
                    $ChatThreadsTableTable,
                    ChatThreadsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChatThreadsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $ChatThreadsTableTable,
      ChatThreadsTableData,
      $$ChatThreadsTableTableFilterComposer,
      $$ChatThreadsTableTableOrderingComposer,
      $$ChatThreadsTableTableAnnotationComposer,
      $$ChatThreadsTableTableCreateCompanionBuilder,
      $$ChatThreadsTableTableUpdateCompanionBuilder,
      (
        ChatThreadsTableData,
        BaseReferences<
          _$ZunoDatabase,
          $ChatThreadsTableTable,
          ChatThreadsTableData
        >,
      ),
      ChatThreadsTableData,
      PrefetchHooks Function()
    >;
typedef $$ChatMessagesTableTableCreateCompanionBuilder =
    ChatMessagesTableCompanion Function({
      required String id,
      required String userId,
      required String threadId,
      required String role,
      required String content,
      Value<String?> provider,
      Value<String?> modelId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ChatMessagesTableTableUpdateCompanionBuilder =
    ChatMessagesTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> threadId,
      Value<String> role,
      Value<String> content,
      Value<String?> provider,
      Value<String?> modelId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$ChatMessagesTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $ChatMessagesTableTable> {
  $$ChatMessagesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get threadId => $composableBuilder(
    column: $table.threadId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChatMessagesTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $ChatMessagesTableTable> {
  $$ChatMessagesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get threadId => $composableBuilder(
    column: $table.threadId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChatMessagesTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $ChatMessagesTableTable> {
  $$ChatMessagesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get threadId =>
      $composableBuilder(column: $table.threadId, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<String> get modelId =>
      $composableBuilder(column: $table.modelId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$ChatMessagesTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $ChatMessagesTableTable,
          ChatMessagesTableData,
          $$ChatMessagesTableTableFilterComposer,
          $$ChatMessagesTableTableOrderingComposer,
          $$ChatMessagesTableTableAnnotationComposer,
          $$ChatMessagesTableTableCreateCompanionBuilder,
          $$ChatMessagesTableTableUpdateCompanionBuilder,
          (
            ChatMessagesTableData,
            BaseReferences<
              _$ZunoDatabase,
              $ChatMessagesTableTable,
              ChatMessagesTableData
            >,
          ),
          ChatMessagesTableData,
          PrefetchHooks Function()
        > {
  $$ChatMessagesTableTableTableManager(
    _$ZunoDatabase db,
    $ChatMessagesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatMessagesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatMessagesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatMessagesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> threadId = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String?> provider = const Value.absent(),
                Value<String?> modelId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatMessagesTableCompanion(
                id: id,
                userId: userId,
                threadId: threadId,
                role: role,
                content: content,
                provider: provider,
                modelId: modelId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String threadId,
                required String role,
                required String content,
                Value<String?> provider = const Value.absent(),
                Value<String?> modelId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatMessagesTableCompanion.insert(
                id: id,
                userId: userId,
                threadId: threadId,
                role: role,
                content: content,
                provider: provider,
                modelId: modelId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChatMessagesTableTable, ChatMessagesTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$ZunoDatabase,
                    $ChatMessagesTableTable,
                    ChatMessagesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChatMessagesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $ChatMessagesTableTable,
      ChatMessagesTableData,
      $$ChatMessagesTableTableFilterComposer,
      $$ChatMessagesTableTableOrderingComposer,
      $$ChatMessagesTableTableAnnotationComposer,
      $$ChatMessagesTableTableCreateCompanionBuilder,
      $$ChatMessagesTableTableUpdateCompanionBuilder,
      (
        ChatMessagesTableData,
        BaseReferences<
          _$ZunoDatabase,
          $ChatMessagesTableTable,
          ChatMessagesTableData
        >,
      ),
      ChatMessagesTableData,
      PrefetchHooks Function()
    >;
typedef $$SyncOutboxTableTableCreateCompanionBuilder =
    SyncOutboxTableCompanion Function({
      Value<int> seq,
      required String targetTable,
      required String recordId,
      required String operation,
      required String payloadJson,
      Value<DateTime> queuedAt,
      Value<int> retryCount,
      Value<String?> lastError,
    });
typedef $$SyncOutboxTableTableUpdateCompanionBuilder =
    SyncOutboxTableCompanion Function({
      Value<int> seq,
      Value<String> targetTable,
      Value<String> recordId,
      Value<String> operation,
      Value<String> payloadJson,
      Value<DateTime> queuedAt,
      Value<int> retryCount,
      Value<String?> lastError,
    });

class $$SyncOutboxTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncOutboxTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncOutboxTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recordId =>
      $composableBuilder(column: $table.recordId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$SyncOutboxTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $SyncOutboxTableTable,
          SyncOutboxTableData,
          $$SyncOutboxTableTableFilterComposer,
          $$SyncOutboxTableTableOrderingComposer,
          $$SyncOutboxTableTableAnnotationComposer,
          $$SyncOutboxTableTableCreateCompanionBuilder,
          $$SyncOutboxTableTableUpdateCompanionBuilder,
          (
            SyncOutboxTableData,
            BaseReferences<
              _$ZunoDatabase,
              $SyncOutboxTableTable,
              SyncOutboxTableData
            >,
          ),
          SyncOutboxTableData,
          PrefetchHooks Function()
        > {
  $$SyncOutboxTableTableTableManager(
    _$ZunoDatabase db,
    $SyncOutboxTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOutboxTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOutboxTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOutboxTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                Value<String> targetTable = const Value.absent(),
                Value<String> recordId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
              }) => SyncOutboxTableCompanion(
                seq: seq,
                targetTable: targetTable,
                recordId: recordId,
                operation: operation,
                payloadJson: payloadJson,
                queuedAt: queuedAt,
                retryCount: retryCount,
                lastError: lastError,
              ),
          createCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                required String targetTable,
                required String recordId,
                required String operation,
                required String payloadJson,
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
              }) => SyncOutboxTableCompanion.insert(
                seq: seq,
                targetTable: targetTable,
                recordId: recordId,
                operation: operation,
                payloadJson: payloadJson,
                queuedAt: queuedAt,
                retryCount: retryCount,
                lastError: lastError,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncOutboxTableTable, SyncOutboxTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$ZunoDatabase,
                    $SyncOutboxTableTable,
                    SyncOutboxTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncOutboxTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $SyncOutboxTableTable,
      SyncOutboxTableData,
      $$SyncOutboxTableTableFilterComposer,
      $$SyncOutboxTableTableOrderingComposer,
      $$SyncOutboxTableTableAnnotationComposer,
      $$SyncOutboxTableTableCreateCompanionBuilder,
      $$SyncOutboxTableTableUpdateCompanionBuilder,
      (
        SyncOutboxTableData,
        BaseReferences<
          _$ZunoDatabase,
          $SyncOutboxTableTable,
          SyncOutboxTableData
        >,
      ),
      SyncOutboxTableData,
      PrefetchHooks Function()
    >;
typedef $$SyncCursorTableTableCreateCompanionBuilder =
    SyncCursorTableCompanion Function({
      required String targetTable,
      required DateTime lastSyncedAt,
      Value<int> rowid,
    });
typedef $$SyncCursorTableTableUpdateCompanionBuilder =
    SyncCursorTableCompanion Function({
      Value<String> targetTable,
      Value<DateTime> lastSyncedAt,
      Value<int> rowid,
    });

class $$SyncCursorTableTableFilterComposer
    extends Composer<_$ZunoDatabase, $SyncCursorTableTable> {
  $$SyncCursorTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncCursorTableTableOrderingComposer
    extends Composer<_$ZunoDatabase, $SyncCursorTableTable> {
  $$SyncCursorTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncCursorTableTableAnnotationComposer
    extends Composer<_$ZunoDatabase, $SyncCursorTableTable> {
  $$SyncCursorTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );
}

class $$SyncCursorTableTableTableManager
    extends
        RootTableManager<
          _$ZunoDatabase,
          $SyncCursorTableTable,
          SyncCursorTableData,
          $$SyncCursorTableTableFilterComposer,
          $$SyncCursorTableTableOrderingComposer,
          $$SyncCursorTableTableAnnotationComposer,
          $$SyncCursorTableTableCreateCompanionBuilder,
          $$SyncCursorTableTableUpdateCompanionBuilder,
          (
            SyncCursorTableData,
            BaseReferences<
              _$ZunoDatabase,
              $SyncCursorTableTable,
              SyncCursorTableData
            >,
          ),
          SyncCursorTableData,
          PrefetchHooks Function()
        > {
  $$SyncCursorTableTableTableManager(
    _$ZunoDatabase db,
    $SyncCursorTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncCursorTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncCursorTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncCursorTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> targetTable = const Value.absent(),
                Value<DateTime> lastSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncCursorTableCompanion(
                targetTable: targetTable,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String targetTable,
                required DateTime lastSyncedAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncCursorTableCompanion.insert(
                targetTable: targetTable,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncCursorTableTable, SyncCursorTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$ZunoDatabase,
                    $SyncCursorTableTable,
                    SyncCursorTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncCursorTableTableProcessedTableManager =
    ProcessedTableManager<
      _$ZunoDatabase,
      $SyncCursorTableTable,
      SyncCursorTableData,
      $$SyncCursorTableTableFilterComposer,
      $$SyncCursorTableTableOrderingComposer,
      $$SyncCursorTableTableAnnotationComposer,
      $$SyncCursorTableTableCreateCompanionBuilder,
      $$SyncCursorTableTableUpdateCompanionBuilder,
      (
        SyncCursorTableData,
        BaseReferences<
          _$ZunoDatabase,
          $SyncCursorTableTable,
          SyncCursorTableData
        >,
      ),
      SyncCursorTableData,
      PrefetchHooks Function()
    >;

class $ZunoDatabaseManager {
  final _$ZunoDatabase _db;
  $ZunoDatabaseManager(this._db);
  $$UserSettingsTableTableTableManager get userSettingsTable =>
      $$UserSettingsTableTableTableManager(_db, _db.userSettingsTable);
  $$BodyMetricsTableTableTableManager get bodyMetricsTable =>
      $$BodyMetricsTableTableTableManager(_db, _db.bodyMetricsTable);
  $$WeeklyCheckinsTableTableTableManager get weeklyCheckinsTable =>
      $$WeeklyCheckinsTableTableTableManager(_db, _db.weeklyCheckinsTable);
  $$ExercisesTableTableTableManager get exercisesTable =>
      $$ExercisesTableTableTableManager(_db, _db.exercisesTable);
  $$PlansTableTableTableManager get plansTable =>
      $$PlansTableTableTableManager(_db, _db.plansTable);
  $$PlanDaysTableTableTableManager get planDaysTable =>
      $$PlanDaysTableTableTableManager(_db, _db.planDaysTable);
  $$PlanExercisesTableTableTableManager get planExercisesTable =>
      $$PlanExercisesTableTableTableManager(_db, _db.planExercisesTable);
  $$WorkoutSessionsTableTableTableManager get workoutSessionsTable =>
      $$WorkoutSessionsTableTableTableManager(_db, _db.workoutSessionsTable);
  $$SessionExercisesTableTableTableManager get sessionExercisesTable =>
      $$SessionExercisesTableTableTableManager(_db, _db.sessionExercisesTable);
  $$SetsTableTableTableManager get setsTable =>
      $$SetsTableTableTableManager(_db, _db.setsTable);
  $$FoodsTableTableTableManager get foodsTable =>
      $$FoodsTableTableTableManager(_db, _db.foodsTable);
  $$CustomFoodsTableTableTableManager get customFoodsTable =>
      $$CustomFoodsTableTableTableManager(_db, _db.customFoodsTable);
  $$MealLogsTableTableTableManager get mealLogsTable =>
      $$MealLogsTableTableTableManager(_db, _db.mealLogsTable);
  $$MealItemsTableTableTableManager get mealItemsTable =>
      $$MealItemsTableTableTableManager(_db, _db.mealItemsTable);
  $$ChatThreadsTableTableTableManager get chatThreadsTable =>
      $$ChatThreadsTableTableTableManager(_db, _db.chatThreadsTable);
  $$ChatMessagesTableTableTableManager get chatMessagesTable =>
      $$ChatMessagesTableTableTableManager(_db, _db.chatMessagesTable);
  $$SyncOutboxTableTableTableManager get syncOutboxTable =>
      $$SyncOutboxTableTableTableManager(_db, _db.syncOutboxTable);
  $$SyncCursorTableTableTableManager get syncCursorTable =>
      $$SyncCursorTableTableTableManager(_db, _db.syncCursorTable);
}
