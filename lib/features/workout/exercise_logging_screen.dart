import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/anatomy_body_view.dart';
import 'package:zuno/core/widgets/dot_ring_timer.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/progression_engine.dart';
import 'package:zuno/domain/rest_timer_state.dart';
import 'package:zuno/domain/unit_converter.dart';
import 'package:zuno/features/workout/rest_timer_controller.dart';

/// Hevy / Strong-style interactive exercise set logger:
/// - Compact 3D Male/Female target muscle badge + editable sets/reps/rest target
/// - Inline editable Set Table (Set | Last Time | Weight | Reps | Done)
/// - Edit ANY set's weight, reps, or warm-up flag before or after checking off
/// - Plain-English effort pills instead of technical jargon
final class ExerciseLoggingScreen extends ConsumerStatefulWidget {
  const ExerciseLoggingScreen({
    super.key,
    required this.sessionId,
    required this.sessionExerciseId,
  });

  final String sessionId;
  final String sessionExerciseId;

  @override
  ConsumerState<ExerciseLoggingScreen> createState() =>
      _ExerciseLoggingScreenState();
}

final class _EditableSetRow {
  _EditableSetRow({
    required this.weightCtrl,
    required this.repsCtrl,
    this.savedSet,
    this.isWarmup = false,
    this.dirty = false,
  });

  final TextEditingController weightCtrl;
  final TextEditingController repsCtrl;
  SetsTableData? savedSet;
  bool isWarmup;
  bool dirty;

  bool get isLogged => savedSet != null;

  void dispose() {
    weightCtrl.dispose();
    repsCtrl.dispose();
  }
}

final class _ExerciseLoggingScreenState
    extends ConsumerState<ExerciseLoggingScreen> {
  final List<_EditableSetRow> _rows = <_EditableSetRow>[];
  List<SetsTableData> _lastSessionSets = const <SetsTableData>[];

  SessionExercisesTableData? _sessionEx;
  ExercisesTableData? _catalog;
  ProgressionSuggestion? _progressionCard;
  PlateauSignal? _plateauCard;
  WeightUnit _unit = WeightUnit.kg;
  double _plateWeightKg = 5.0;
  int _selectedRir = 2; // 4 = Easy, 2 = Just right, 1 = Tough, 0 = All-out
  bool _formShaky = false;
  String? _inlineTip;
  bool _justHitPr = false;
  bool _hasOverlayPerm = true;
  int _extraRows = 0;
  Timer? _timerTick;

  @override
  void initState() {
    super.initState();
    _load();
    _timerTick = Timer.periodic(const Duration(milliseconds: 500), (_) {
      final timer = ref.read(restTimerProvider);
      if (mounted && timer.isActive) {
        if (timer.isFinished(DateTime.now())) {
          unawaited(ref.read(restTimerProvider.notifier).notifyZeroIfNeeded());
        }
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timerTick?.cancel();
    for (final r in _rows) {
      r.dispose();
    }
    super.dispose();
  }

  String _formatNum(double value) {
    if ((value - value.round()).abs() < 0.05) {
      return '${value.round()}';
    }
    return value.toStringAsFixed(1);
  }

  String _displayWeightText(double kg) {
    final val = UnitConverter.kgToDisplay(
      kg,
      _unit,
      plateWeightKg: _plateWeightKg,
    );
    return _formatNum(val);
  }

  void _rebuildRows(
    SessionExercisesTableData target,
    List<SetsTableData> loggedSets,
    List<SetsTableData> lastSets,
  ) {
    for (final r in _rows) {
      r.dispose();
    }
    _rows.clear();

    final desiredCount = math.max(
      target.targetSets + _extraRows,
      loggedSets.length,
    );

    for (var i = 0; i < desiredCount; i++) {
      if (i < loggedSets.length) {
        final s = loggedSets[i];
        _rows.add(
          _EditableSetRow(
            savedSet: s,
            isWarmup: s.isWarmup,
            weightCtrl: TextEditingController(
              text: _displayWeightText(s.weightKg),
            ),
            repsCtrl: TextEditingController(text: '${s.reps}'),
          ),
        );
      } else {
        // Pre-fill pending row from last session's matching set, previous logged set, or sensible default
        String weightPrefill = '20';
        String repsPrefill = '${target.targetRepMin}';
        if (i < lastSets.length) {
          weightPrefill = _displayWeightText(lastSets[i].weightKg);
          repsPrefill = '${lastSets[i].reps}';
        } else if (loggedSets.isNotEmpty) {
          weightPrefill = _displayWeightText(loggedSets.last.weightKg);
          repsPrefill = '${loggedSets.last.reps}';
        } else if (lastSets.isNotEmpty) {
          weightPrefill = _displayWeightText(lastSets.last.weightKg);
          repsPrefill = '${lastSets.last.reps}';
        }
        _rows.add(
          _EditableSetRow(
            weightCtrl: TextEditingController(text: weightPrefill),
            repsCtrl: TextEditingController(text: repsPrefill),
          ),
        );
      }
    }
  }

  Future<void> _load({bool preserveUnit = false}) async {
    final sRepo = ref.read(sessionRepositoryProvider);
    final wRepo = ref.read(workoutRepositoryProvider);
    final settings = await wRepo.getSettings();
    final allEx = await sRepo.getSessionExercises(widget.sessionId);
    final target = allEx.firstWhere((e) => e.id == widget.sessionExerciseId);
    final catalog = await wRepo.getExerciseBySlug(target.exerciseSlug);
    final sets = await sRepo.getSetsForExercise(target.id);
    final history = await sRepo.recentLiftHistory(target.exerciseSlug);
    final lastSets = await sRepo.lastSessionSetsForSlug(
      target.exerciseSlug,
      excludeSessionId: widget.sessionId,
    );
    final hasOverlay = await ref
        .read(restTimerProvider.notifier)
        .hasOverlayPermission();

    final unit = preserveUnit
        ? _unit
        : UnitConverter.parseUnit(settings?.unitSystem ?? 'kg');
    final plateKg =
        target.plateWeightOverrideKg ?? settings?.plateWeightKg ?? 5.0;

    final prog = ProgressionEngine.evaluateDoubleProgression(
      recentSessionsOldestFirst: history,
      repMin: target.targetRepMin,
      repMax: target.targetRepMax,
      equipment: catalog?.equipment ?? 'machine',
      plateWeightKg: plateKg,
    );
    final plateau = ProgressionEngine.detectPlateau(history);

    if (mounted) {
      setState(() {
        _sessionEx = target;
        _catalog = catalog;
        _lastSessionSets = lastSets;
        _unit = unit;
        _plateWeightKg = plateKg;
        _progressionCard = prog;
        _plateauCard = plateau;
        _hasOverlayPerm = hasOverlay;
        _rebuildRows(target, sets, lastSets);
      });
    }
  }

  Future<void> _saveOrLogRow(int index) async {
    final ex = _sessionEx;
    if (ex == null || index < 0 || index >= _rows.length) return;
    final row = _rows[index];
    final displayWeight = double.tryParse(row.weightCtrl.text.trim()) ?? 0;
    final reps = int.tryParse(row.repsCtrl.text.trim()) ?? 0;
    if (reps <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter at least 1 rep to log this set.')),
      );
      return;
    }

    final weightKg = UnitConverter.displayToKg(
      displayWeight,
      _unit,
      plateWeightKg: _plateWeightKg,
    );
    final sRepo = ref.read(sessionRepositoryProvider);

    if (row.savedSet != null) {
      await sRepo.updateSet(
        setId: row.savedSet!.id,
        weightKg: weightKg,
        reps: reps,
        displayUnit: UnitConverter.unitCode(_unit),
        isWarmup: row.isWarmup,
        rir: _selectedRir,
        formBroke: _formShaky,
      );
      unawaited(HapticFeedback.selectionClick());
      await _load(preserveUnit: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Updated set ${index + 1}.')),
        );
      }
      return;
    }

    final isPr = await sRepo.logSet(
      sessionExercise: ex,
      weightKg: weightKg,
      reps: reps,
      displayUnit: UnitConverter.unitCode(_unit),
      rir: _selectedRir,
      formBroke: _formShaky,
      isWarmup: row.isWarmup,
    );

    unawaited(HapticFeedback.lightImpact());
    if (!row.isWarmup) {
      await ref
          .read(restTimerProvider.notifier)
          .start(
            durationSec: ex.restSec,
            exerciseSlug: ex.exerciseSlug,
            exerciseName: ex.exerciseNameSnapshot,
          );
    }

    final tip = row.isWarmup
        ? 'Warm-up set logged.'
        : ProgressionEngine.inlinePostSetTip(
            reps: reps,
            repMin: ex.targetRepMin,
            repMax: ex.targetRepMax,
            formBroke: _formShaky,
          );

    await _load(preserveUnit: true);
    if (mounted) {
      setState(() {
        _inlineTip = tip;
        _justHitPr = isPr;
        _formShaky = false;
      });
    }
  }

  Future<void> _deleteRow(int index) async {
    if (index < 0 || index >= _rows.length) return;
    final row = _rows[index];
    if (row.savedSet != null) {
      await ref.read(sessionRepositoryProvider).deleteSet(row.savedSet!.id);
      await _load(preserveUnit: true);
    } else if (_rows.length > 1) {
      setState(() {
        row.dispose();
        _rows.removeAt(index);
        if (_extraRows > 0) _extraRows--;
      });
    }
  }

  void _addBlankSet() {
    HapticFeedback.selectionClick();
    final prev = _rows.isNotEmpty ? _rows.last : null;
    setState(() {
      _extraRows++;
      _rows.add(
        _EditableSetRow(
          weightCtrl: TextEditingController(
            text: prev?.weightCtrl.text ?? '20',
          ),
          repsCtrl: TextEditingController(
            text: prev?.repsCtrl.text ?? '${_sessionEx?.targetRepMin ?? 10}',
          ),
        ),
      );
    });
  }

  Future<void> _editTargetsDialog() async {
    final ex = _sessionEx;
    if (ex == null) return;
    final setsCtrl = TextEditingController(text: '${ex.targetSets}');
    final minCtrl = TextEditingController(text: '${ex.targetRepMin}');
    final maxCtrl = TextEditingController(text: '${ex.targetRepMax}');
    final restCtrl = TextEditingController(text: '${ex.restSec}');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Sets, Reps & Rest'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: setsCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Target Sets'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: restCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Rest (sec)'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: minCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Min Reps'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: maxCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Max Reps'),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref
          .read(sessionRepositoryProvider)
          .updateSessionExerciseTargets(
            sessionExerciseId: ex.id,
            targetSets: int.tryParse(setsCtrl.text) ?? ex.targetSets,
            repMin: int.tryParse(minCtrl.text) ?? ex.targetRepMin,
            repMax: int.tryParse(maxCtrl.text) ?? ex.targetRepMax,
            restSec: int.tryParse(restCtrl.text) ?? ex.restSec,
          );
      await _load(preserveUnit: true);
    }
    setsCtrl.dispose();
    minCtrl.dispose();
    maxCtrl.dispose();
    restCtrl.dispose();
  }

  String _formatRest(int sec) {
    final m = sec ~/ 60;
    final s = sec % 60;
    if (m == 0) return '${s}s';
    if (s == 0) return '$m min';
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final timer = ref.watch(restTimerProvider);
    final ex = _sessionEx;
    if (ex == null) {
      return const Scaffold(body: Center(child: DotScanner()));
    }

    final now = DateTime.now();
    final remSec = timer.remainingSeconds(now);
    final unitLabel = switch (_unit) {
      WeightUnit.kg => 'kg',
      WeightUnit.lbs => 'lbs',
      WeightUnit.plates => 'Plates',
    };

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          ex.exerciseNameSnapshot,
          overflow: TextOverflow.ellipsis,
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.info_outline_rounded, color: colors.text),
            tooltip: 'Exercise Guide',
            onPressed: () => context.push('/exercises/${ex.exerciseSlug}'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ZunoSpacing.s16,
          ZunoSpacing.s12,
          ZunoSpacing.s16,
          96,
        ),
        children: <Widget>[
          // Compact 3D Target Muscle + Editable Goals Card
          ZunoCard(
            child: Row(
              children: <Widget>[
                AnatomyBodyView(
                  highlightedMuscles: <String>{
                    _catalog?.primaryMuscle ?? 'chest',
                  },
                  height: 112,
                  showFlipToggle: false,
                ),
                const SizedBox(width: ZunoSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      GestureDetector(
                        onTap: _editTargetsDialog,
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                '${ex.targetSets} sets • ${ex.targetRepMin}-${ex.targetRepMax} reps',
                                style: ZunoTextStyles.headingMedium(
                                  colors.text,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.edit_rounded,
                              size: 16,
                              color: colors.accentText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rest ${_formatRest(ex.restSec)}  •  Tap pencil to edit goal',
                        style: ZunoTextStyles.bodyMedium(
                          colors.textSecondary,
                        ).copyWith(fontSize: 12.5),
                      ),
                      const SizedBox(height: ZunoSpacing.s8),
                      Wrap(
                        spacing: 6,
                        children: <Widget>[
                          for (final u in WeightUnit.values)
                            ZunoPillChip(
                              label: u == WeightUnit.plates
                                  ? 'Plates'
                                  : UnitConverter.unitCode(u),
                              selected: _unit == u,
                              onTap: () {
                                setState(() => _unit = u);
                                _load(preserveUnit: true);
                              },
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (_progressionCard != null) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s12),
            ZunoCard(
              elevatedTone: true,
              borderColor: colors.positive.withValues(alpha: 0.45),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(
                    Icons.trending_up_rounded,
                    color: colors.positive,
                    size: 20,
                  ),
                  const SizedBox(width: ZunoSpacing.s8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          _progressionCard!.headline,
                          style: ZunoTextStyles.bodyMedium(
                            colors.positive,
                          ).copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _progressionCard!.detail,
                          style: ZunoTextStyles.bodyMedium(colors.text),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (_plateauCard != null) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s12),
            ZunoCard(
              elevatedTone: true,
              borderColor: colors.caution.withValues(alpha: 0.45),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Same weight for 3 workouts. Ideas to break through:',
                    style: ZunoTextStyles.bodyMedium(
                      colors.caution,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  for (final opt in _plateauCard!.options.take(2))
                    Text(
                      '• $opt',
                      style: ZunoTextStyles.bodyMedium(colors.text),
                    ),
                ],
              ),
            ),
          ],
          if (timer.isActive) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s12),
            ZunoCard(
              child: Column(
                children: <Widget>[
                  DotRingGauge(
                    progress: timer.progress(now),
                    centerText: RestTimerState.formatMmSs(remSec),
                    subtitle: remSec == 0 ? 'READY FOR NEXT SET' : 'REST TIMER',
                    alertPulse: remSec <= 10,
                  ),
                  const SizedBox(height: ZunoSpacing.s12),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: ZunoButton(
                          label: '-30s',
                          compact: true,
                          variant: ZunoButtonVariant.secondary,
                          onPressed: () =>
                              ref.read(restTimerProvider.notifier).adjust(-30),
                        ),
                      ),
                      const SizedBox(width: ZunoSpacing.s8),
                      Expanded(
                        child: ZunoButton(
                          label: '+30s',
                          compact: true,
                          variant: ZunoButtonVariant.secondary,
                          onPressed: () =>
                              ref.read(restTimerProvider.notifier).adjust(30),
                        ),
                      ),
                      const SizedBox(width: ZunoSpacing.s8),
                      Expanded(
                        child: ZunoButton(
                          label: 'Skip',
                          compact: true,
                          variant: ZunoButtonVariant.text,
                          onPressed: () =>
                              ref.read(restTimerProvider.notifier).skip(),
                        ),
                      ),
                    ],
                  ),
                  if (!_hasOverlayPerm) ...<Widget>[
                    const SizedBox(height: ZunoSpacing.s8),
                    ZunoButton(
                      label: 'Show Timer Over Other Apps',
                      compact: true,
                      variant: ZunoButtonVariant.secondary,
                      onPressed: () async {
                        final granted = await ref
                            .read(restTimerProvider.notifier)
                            .requestOverlayPermission();
                        if (mounted) setState(() => _hasOverlayPerm = granted);
                      },
                    ),
                  ],
                ],
              ),
            ),
          ],
          if (_inlineTip != null) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s12),
            ZunoCard(
              borderColor: (_justHitPr ? colors.positive : colors.caution)
                  .withValues(alpha: 0.5),
              onTap: () => setState(() => _inlineTip = null),
              child: Row(
                children: <Widget>[
                  Icon(
                    _justHitPr
                        ? Icons.emoji_events_rounded
                        : Icons.lightbulb_outline_rounded,
                    color: _justHitPr ? colors.positive : colors.caution,
                    size: 20,
                  ),
                  const SizedBox(width: ZunoSpacing.s8),
                  Expanded(
                    child: Text(
                      '${_justHitPr ? "New Personal Best! " : ""}$_inlineTip',
                      style: ZunoTextStyles.bodyMedium(
                        _justHitPr ? colors.positive : colors.text,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: colors.textSecondary,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: ZunoSpacing.s16),
          // Hevy / Strong-style Inline Editable Set Table
          ZunoCard(
            padding: const EdgeInsets.all(ZunoSpacing.s12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Table Column Header
                Padding(
                  padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 40,
                        child: Text(
                          'Set',
                          textAlign: TextAlign.center,
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ).copyWith(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'Last Time',
                          textAlign: TextAlign.center,
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ).copyWith(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          unitLabel,
                          textAlign: TextAlign.center,
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ).copyWith(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'Reps',
                          textAlign: TextAlign.center,
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ).copyWith(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 72),
                    ],
                  ),
                ),
                for (var i = 0; i < _rows.length; i++) ...<Widget>[
                  _buildSetRow(i, colors),
                  if (i < _rows.length - 1) const SizedBox(height: 8),
                ],
                const SizedBox(height: ZunoSpacing.s12),
                ZunoButton(
                  label: 'Add Set',
                  icon: Icons.add_rounded,
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: _addBlankSet,
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          // Plain-English Effort & Form Card
          ZunoCard(
            padding: const EdgeInsets.all(ZunoSpacing.s12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'How hard did the set feel? (optional)',
                  style: ZunoTextStyles.bodyMedium(
                    colors.textSecondary,
                  ).copyWith(fontSize: 13),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: <Widget>[
                    for (final opt in <(int, String)>[
                      (4, 'Easy'),
                      (2, 'Just right'),
                      (1, 'Tough'),
                      (0, 'All-out'),
                    ])
                      ZunoPillChip(
                        label: opt.$2,
                        selected: _selectedRir == opt.$1,
                        onTap: () => setState(() => _selectedRir = opt.$1),
                      ),
                    ZunoPillChip(
                      label: _formShaky ? 'Form got shaky' : 'Form felt solid',
                      icon: _formShaky
                          ? Icons.warning_amber_rounded
                          : Icons.check_circle_outline_rounded,
                      selected: _formShaky,
                      onTap: () => setState(() => _formShaky = !_formShaky),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s16),
          ZunoButton(
            label: 'Back to Workout Checklist',
            icon: Icons.check_rounded,
            variant: ZunoButtonVariant.secondary,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSetRow(int index, ZunoColors colors) {
    final row = _rows[index];
    final prevSet = index < _lastSessionSets.length
        ? _lastSessionSets[index]
        : null;
    final lastText = prevSet == null
        ? '-'
        : '${_displayWeightText(prevSet.weightKg)} x ${prevSet.reps}';

    final isDone = row.isLogged && !row.dirty;
    final rowBg = isDone
        ? colors.positive.withValues(alpha: 0.10)
        : colors.surface2;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: rowBg,
        borderRadius: ZunoRadius.smBorder,
        border: Border.all(
          color: row.dirty
              ? colors.accent
              : (isDone ? colors.positive.withValues(alpha: 0.4) : colors.line),
        ),
      ),
      child: Row(
        children: <Widget>[
          // Tappable Set Number / Warm-up badge
          GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() {
                row.isWarmup = !row.isWarmup;
                if (row.isLogged) row.dirty = true;
              });
            },
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: row.isWarmup
                    ? colors.caution.withValues(alpha: 0.2)
                    : colors.surface1,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: row.isWarmup ? colors.caution : colors.line,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                row.isWarmup ? 'W' : '${index + 1}',
                style: ZunoTextStyles.bodyMedium(
                  row.isWarmup ? colors.caution : colors.text,
                ).copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          // Previous session reference
          Expanded(
            flex: 2,
            child: Text(
              lastText,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ZunoTextStyles.bodyMedium(
                colors.textSecondary,
              ).copyWith(fontSize: 12.5),
            ),
          ),
          // Inline Weight Input
          Expanded(
            flex: 2,
            child: _CompactNumberField(
              controller: row.weightCtrl,
              allowDecimal: true,
              onChanged: (_) {
                if (row.isLogged && !row.dirty) {
                  setState(() => row.dirty = true);
                }
              },
            ),
          ),
          const SizedBox(width: 6),
          // Inline Reps Input
          Expanded(
            flex: 2,
            child: _CompactNumberField(
              controller: row.repsCtrl,
              allowDecimal: false,
              onChanged: (_) {
                if (row.isLogged && !row.dirty) {
                  setState(() => row.dirty = true);
                }
              },
            ),
          ),
          const SizedBox(width: 6),
          // Checkmark (Log or Save Edit)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _saveOrLogRow(index),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: row.dirty
                    ? colors.accent
                    : (isDone ? colors.positive : colors.surface1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: row.dirty
                      ? colors.accent
                      : (isDone ? colors.positive : colors.line),
                ),
              ),
              alignment: Alignment.center,
              child: Icon(
                row.dirty ? Icons.save_rounded : Icons.check_rounded,
                size: 20,
                color: (row.dirty || isDone)
                    ? ZunoPalette.pureWhite
                    : colors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 4),
          // Delete row icon
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _deleteRow(index),
            child: SizedBox(
              width: 28,
              height: 38,
              child: Icon(
                Icons.delete_outline_rounded,
                size: 18,
                color: colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final class _CompactNumberField extends StatelessWidget {
  const _CompactNumberField({
    required this.controller,
    required this.allowDecimal,
    required this.onChanged,
  });

  final TextEditingController controller;
  final bool allowDecimal;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return SizedBox(
      height: 38,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.numberWithOptions(decimal: allowDecimal),
        style: ZunoTextStyles.bodyLarge(
          colors.text,
        ).copyWith(fontWeight: FontWeight.w700),
        decoration: InputDecoration(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 4,
            vertical: 8,
          ),
          filled: true,
          fillColor: colors.surface1,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: colors.line),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: colors.line),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: colors.accent, width: 1.5),
          ),
        ),
      ),
    );
  }
}
