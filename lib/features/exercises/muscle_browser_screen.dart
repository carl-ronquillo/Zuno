import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/anatomy_body_view.dart';
import 'package:zuno/core/widgets/exercise_equipment_icon.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

/// Interactive Exercise & 3D Muscle Browser:
/// Tap directly on the 3D Male/Female body model (or pick a muscle chip),
/// search by name, and filter by popularity or equipment.
final class MuscleBrowserScreen extends ConsumerStatefulWidget {
  const MuscleBrowserScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<MuscleBrowserScreen> createState() =>
      _MuscleBrowserScreenState();
}

final class _MuscleBrowserScreenState
    extends ConsumerState<MuscleBrowserScreen> {
  static const List<(String, String)> _muscles = <(String, String)>[
    ('chest', 'Chest'),
    ('back', 'Back'),
    ('shoulders', 'Shoulders'),
    ('biceps', 'Biceps'),
    ('triceps', 'Triceps'),
    ('quads', 'Quads'),
    ('hamstrings', 'Hamstrings'),
    ('glutes', 'Glutes'),
    ('calves', 'Calves'),
    ('abs', 'Abs'),
    ('forearms', 'Forearms'),
  ];

  static const List<(String, String)> _equipmentOptions = <(String, String)>[
    ('all', 'All Gear'),
    ('barbell', 'Barbell'),
    ('dumbbell', 'Dumbbell'),
    ('machine', 'Machine'),
    ('cable', 'Cable'),
    ('bodyweight', 'Bodyweight'),
    ('smith', 'Smith'),
  ];

  final _searchCtrl = TextEditingController();
  String _selectedMuscle = 'chest';
  String _selectedEquipment = 'all';
  String _query = '';
  int _tab = 0; // 0 = Popular, 1 = Top Picks, 2 = All
  List<ExercisesTableData> _items = const <ExercisesTableData>[];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _titleCase(String raw) {
    if (raw.isEmpty) return raw;
    return raw
        .split(RegExp(r'[\s_-]+'))
        .where((s) => s.isNotEmpty)
        .map((s) => '${s[0].toUpperCase()}${s.substring(1)}')
        .join(' ');
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final list = await ref
        .read(workoutRepositoryProvider)
        .listExercises(
          primaryMuscle: _query.isNotEmpty ? null : _selectedMuscle,
          equipment: _selectedEquipment == 'all' ? null : _selectedEquipment,
          mostKnownOnly: _query.isEmpty && _tab == 0,
          bestPickOnly: _query.isEmpty && _tab == 1,
        );
    final filtered = _query.isEmpty
        ? list
        : list
              .where(
                (e) =>
                    e.name.toLowerCase().contains(_query) ||
                    e.primaryMuscle.toLowerCase().contains(_query) ||
                    e.equipment.toLowerCase().contains(_query),
              )
              .toList();
    if (mounted) {
      setState(() {
        _items = filtered;
        _loading = false;
      });
    }
  }

  Future<void> _toggleGenderModel(String currentGender) async {
    final next = currentGender == 'female' ? 'male' : 'female';
    await ref
        .read(workoutRepositoryProvider)
        .saveSettings(UserSettingsTableCompanion(sex: Value(next)));
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final gender = ref.watch(bodyModelGenderProvider);

    final content = ListView(
      padding: const EdgeInsets.fromLTRB(
        ZunoSpacing.s16,
        ZunoSpacing.s12,
        ZunoSpacing.s16,
        96,
      ),
      children: <Widget>[
        // Search bar
        TextField(
          controller: _searchCtrl,
          onChanged: (v) {
            setState(() => _query = v.trim().toLowerCase());
            _load();
          },
          decoration: InputDecoration(
            hintText: 'Search 150+ exercises...',
            prefixIcon: Icon(
              Icons.search_rounded,
              color: colors.textSecondary,
              size: 20,
            ),
            suffixIcon: _query.isNotEmpty
                ? IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: colors.textSecondary,
                      size: 18,
                    ),
                    onPressed: () {
                      _searchCtrl.clear();
                      setState(() => _query = '');
                      _load();
                    },
                  )
                : null,
          ),
        ),
        const SizedBox(height: ZunoSpacing.s12),
        // Interactive 3D Male/Female Anatomy Showcase Card
        ZunoCard(
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _titleCase(_selectedMuscle),
                        style: ZunoTextStyles.headingLarge(colors.text),
                      ),
                      Text(
                        'Tap any muscle on the 3D body',
                        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                      ),
                    ],
                  ),
                  ZunoPillChip(
                    label: gender == 'female' ? 'Female' : 'Male',
                    icon: gender == 'female'
                        ? Icons.female_rounded
                        : Icons.male_rounded,
                    selected: false,
                    onTap: () => _toggleGenderModel(gender),
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s12),
              AnatomyBodyView(
                highlightedMuscles: <String>{_selectedMuscle},
                height: 270,
                onMuscleTap: (muscle) {
                  setState(() {
                    _selectedMuscle = muscle;
                    if (_query.isNotEmpty) {
                      _searchCtrl.clear();
                      _query = '';
                    }
                  });
                  _load();
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s12),
        // Muscle quick chips
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _muscles.length,
            separatorBuilder: (_, _) => const SizedBox(width: ZunoSpacing.s8),
            itemBuilder: (ctx, i) {
              final (slug, label) = _muscles[i];
              return ZunoPillChip(
                label: label,
                selected: _selectedMuscle == slug && _query.isEmpty,
                onTap: () {
                  setState(() {
                    _selectedMuscle = slug;
                    _searchCtrl.clear();
                    _query = '';
                  });
                  _load();
                },
              );
            },
          ),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        // Filter row: Popular / Top Picks / All + Equipment
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: <Widget>[
              for (final entry in <(int, String)>[
                (0, 'Popular'),
                (1, 'Top Picks'),
                (2, 'All'),
              ]) ...<Widget>[
                ZunoPillChip(
                  label: entry.$2,
                  selected: _tab == entry.$1,
                  onTap: () {
                    setState(() => _tab = entry.$1);
                    _load();
                  },
                ),
                const SizedBox(width: ZunoSpacing.s8),
              ],
              for (final (eqSlug, eqLabel) in _equipmentOptions) ...<Widget>[
                ZunoPillChip(
                  label: eqLabel,
                  selected: _selectedEquipment == eqSlug,
                  onTap: () {
                    setState(() => _selectedEquipment = eqSlug);
                    _load();
                  },
                ),
                const SizedBox(width: ZunoSpacing.s8),
              ],
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Text(
                _query.isNotEmpty
                    ? '${_items.length} ${_items.length == 1 ? 'match' : 'matches'} for "$_query"'
                    : '${_items.length} ${_titleCase(_selectedMuscle)} ${_items.length == 1 ? 'exercise' : 'exercises'}',
                style: ZunoTextStyles.bodyMedium(colors.textSecondary),
              ),
            ),
            if (_selectedEquipment != 'all' || _query.isNotEmpty || _tab != 0)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  _searchCtrl.clear();
                  setState(() {
                    _query = '';
                    _selectedEquipment = 'all';
                    _tab = 0;
                  });
                  _load();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  child: Text(
                    'Reset filters',
                    style: ZunoTextStyles.bodyMedium(colors.accentText)
                        .copyWith(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s8),
        if (_loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: ZunoSpacing.s32),
            child: Center(child: DotScanner()),
          )
        else if (_items.isEmpty)
          ZunoCard(
            child: Column(
              children: <Widget>[
                Icon(
                  Icons.search_off_rounded,
                  size: 32,
                  color: colors.textSecondary,
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Text(
                  'No exercises match this filter',
                  style: ZunoTextStyles.headingMedium(colors.text),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'Show All Exercises',
                  compact: true,
                  fullWidth: false,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () {
                    _searchCtrl.clear();
                    setState(() {
                      _query = '';
                      _selectedEquipment = 'all';
                      _tab = 2;
                    });
                    _load();
                  },
                ),
              ],
            ),
          )
        else
          for (final ex in _items) ...<Widget>[
            ZunoCard(
              padding: const EdgeInsets.all(ZunoSpacing.s12),
              onTap: () => context.push('/exercises/${ex.slug}'),
              child: Row(
                children: <Widget>[
                  ExerciseEquipmentIcon(
                    slug: ex.slug,
                    equipment: ex.equipment,
                    primaryMuscle: ex.primaryMuscle,
                    size: 54,
                  ),
                  const SizedBox(width: ZunoSpacing.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                ex.name,
                                style: ZunoTextStyles.bodyLarge(colors.text)
                                    .copyWith(fontWeight: FontWeight.w600),
                              ),
                            ),
                            if (ex.isBestPick)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.accent.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Top Pick',
                                  style:
                                      ZunoTextStyles.bodyMedium(
                                        colors.accentText,
                                      ).copyWith(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${_titleCase(ex.primaryMuscle)}  •  ${_titleCase(ex.equipment)}  •  ${ex.defaultRepMin}-${ex.defaultRepMax} reps',
                          style: ZunoTextStyles.bodyMedium(colors.textSecondary)
                              .copyWith(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colors.textSecondary,
                    size: 22,
                  ),
                ],
              ),
            ),
            const SizedBox(height: ZunoSpacing.s8),
          ],
      ],
    );

    if (widget.embedded) {
      return content;
    }
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Exercises',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: content,
    );
  }
}
