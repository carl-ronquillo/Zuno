import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_body_map.dart';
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

/// Exercise logging screen: body map, last session numbers, kg/lbs/plates
/// entry, RIR + form-broke toggle, inline rule tips, double progression alert,
/// and live depleting dot-ring rest timer with overlay permission prompt.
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

final class _ExerciseLoggingScreenState
    extends ConsumerState<ExerciseLoggingScreen> {
  final _weightCtrl = TextEditingController(text: '40');
  final _repsCtrl = TextEditingController(text: '10');
  final _rirCtrl = TextEditingController(text: '2');

  SessionExercisesTableData? _sessionEx;
  ExercisesTableData? _catalog;
  List<SetsTableData> _loggedSets = const <SetsTableData>[];
  ProgressionSuggestion? _progressionCard;
  PlateauSignal? _plateauCard;
  WeightUnit _unit = WeightUnit.kg;
  double _plateWeightKg = 5.0;
  bool _formBroke = false;
  bool _isWarmup = false;
  String? _inlineTip;
  bool _justHitPr = false;
  bool _hasOverlayPerm = true;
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
    _weightCtrl.dispose();
    _repsCtrl.dispose();
    _rirCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final sRepo = ref.read(sessionRepositoryProvider);
    final wRepo = ref.read(workoutRepositoryProvider);
    final settings = await wRepo.getSettings();
    final allEx = await sRepo.getSessionExercises(widget.sessionId);
    final target = allEx.firstWhere((e) => e.id == widget.sessionExerciseId);
    final catalog = await wRepo.getExerciseBySlug(target.exerciseSlug);
    final sets = await sRepo.getSetsForExercise(target.id);
    final history = await sRepo.recentLiftHistory(target.exerciseSlug);
    final hasOverlay = await ref
        .read(restTimerProvider.notifier)
        .hasOverlayPermission();

    final unit = UnitConverter.parseUnit(settings?.unitSystem ?? 'kg');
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
        _loggedSets = sets;
        _unit = unit;
        _plateWeightKg = plateKg;
        _progressionCard = prog;
        _plateauCard = plateau;
        _hasOverlayPerm = hasOverlay;
      });
    }
  }

  Future<void> _logSet() async {
    final ex = _sessionEx;
    if (ex == null) return;
    final displayWeight = double.tryParse(_weightCtrl.text) ?? 0;
    final reps = int.tryParse(_repsCtrl.text) ?? 0;
    if (reps <= 0) return;

    final weightKg = UnitConverter.displayToKg(
      displayWeight,
      _unit,
      plateWeightKg: _plateWeightKg,
    );
    final rir = int.tryParse(_rirCtrl.text);

    final isPr = await ref
        .read(sessionRepositoryProvider)
        .logSet(
          sessionExercise: ex,
          weightKg: weightKg,
          reps: reps,
          displayUnit: UnitConverter.unitCode(_unit),
          rir: rir,
          formBroke: _formBroke,
          isWarmup: _isWarmup,
        );

    unawaited(HapticFeedback.lightImpact());
    if (!_isWarmup) {
      await ref
          .read(restTimerProvider.notifier)
          .start(
            durationSec: ex.restSec,
            exerciseSlug: ex.exerciseSlug,
            exerciseName: ex.exerciseNameSnapshot,
          );
    }

    final tip = _isWarmup
        ? 'Warm-up set logged.'
        : ProgressionEngine.inlinePostSetTip(
            reps: reps,
            repMin: ex.targetRepMin,
            repMax: ex.targetRepMax,
            formBroke: _formBroke,
          );

    await _load();
    if (mounted) {
      setState(() {
        _inlineTip = tip;
        _justHitPr = isPr;
        _formBroke = false;
      });
    }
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

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          ex.exerciseNameSnapshot,
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        children: <Widget>[
          ZunoCard(
            child: Row(
              children: <Widget>[
                DotBodyMap(
                  primaryMuscle: _catalog?.primaryMuscle ?? 'chest',
                  pitch: 5,
                ),
                const SizedBox(width: ZunoSpacing.s16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'TARGET: ${ex.targetSets} x ${ex.targetRepMin}-${ex.targetRepMax}',
                        style: ZunoTextStyles.labelMono(colors.accentText),
                      ),
                      const SizedBox(height: ZunoSpacing.s4),
                      Text(
                        'Rest ${ex.restSec}s / Unit ${UnitConverter.unitCode(_unit).toUpperCase()}',
                        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                      ),
                      const SizedBox(height: ZunoSpacing.s8),
                      Wrap(
                        spacing: ZunoSpacing.s4,
                        children: <Widget>[
                          for (final u in WeightUnit.values)
                            ZunoButton(
                              label: UnitConverter.unitCode(u).toUpperCase(),
                              fullWidth: false,
                              variant: _unit == u
                                  ? ZunoButtonVariant.primary
                                  : ZunoButtonVariant.secondary,
                              onPressed: () => setState(() => _unit = u),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    _progressionCard!.headline.toUpperCase(),
                    style: ZunoTextStyles.labelMono(colors.positive),
                  ),
                  const SizedBox(height: ZunoSpacing.s4),
                  Text(
                    _progressionCard!.detail,
                    style: ZunoTextStyles.bodyMedium(colors.text),
                  ),
                ],
              ),
            ),
          ],
          if (_plateauCard != null) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s12),
            ZunoCard(
              elevatedTone: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'PLATEAU DETECTED (3+ SESSIONS)',
                    style: ZunoTextStyles.labelMono(colors.caution),
                  ),
                  const SizedBox(height: ZunoSpacing.s4),
                  for (final opt in _plateauCard!.options.take(2))
                    Text(
                      '+ $opt',
                      style: ZunoTextStyles.bodyMedium(colors.text),
                    ),
                ],
              ),
            ),
          ],
          if (timer.isActive) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s16),
            ZunoCard(
              child: Column(
                children: <Widget>[
                  DotRingGauge(
                    progress: timer.progress(now),
                    centerText: RestTimerState.formatMmSs(remSec),
                    subtitle: remSec == 0 ? 'REST COMPLETE' : 'REST TIMER',
                    alertPulse: remSec <= 10,
                  ),
                  const SizedBox(height: ZunoSpacing.s12),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: ZunoButton(
                          label: '-30s',
                          variant: ZunoButtonVariant.secondary,
                          onPressed: () =>
                              ref.read(restTimerProvider.notifier).adjust(-30),
                        ),
                      ),
                      const SizedBox(width: ZunoSpacing.s8),
                      Expanded(
                        child: ZunoButton(
                          label: '+30s',
                          variant: ZunoButtonVariant.secondary,
                          onPressed: () =>
                              ref.read(restTimerProvider.notifier).adjust(30),
                        ),
                      ),
                      const SizedBox(width: ZunoSpacing.s8),
                      Expanded(
                        child: ZunoButton(
                          label: 'SKIP',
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
                      label: 'ENABLE FLOATING OVERLAY TIMER',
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
            GestureDetector(
              onTap: () => setState(() => _inlineTip = null),
              child: ZunoCard(
                child: Text(
                  '${_justHitPr ? "PR LOGGED! " : ""}$_inlineTip (Tap to dismiss)',
                  style: ZunoTextStyles.bodyMedium(
                    _justHitPr ? colors.positive : colors.caution,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: ZunoSpacing.s16),
          Text(
            'LOGGED SETS',
            style: ZunoTextStyles.labelMono(colors.textSecondary),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          for (final s in _loggedSets)
            Padding(
              padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
              child: ZunoCard(
                padding: const EdgeInsets.all(ZunoSpacing.s12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'SET ${s.setNumber}${s.isWarmup ? " (W)" : ""}',
                      style: ZunoTextStyles.labelMono(colors.textSecondary),
                    ),
                    Text(
                      '${UnitConverter.formatWeight(s.weightKg, _unit, plateWeightKg: _plateWeightKg)} x ${s.reps}',
                      style: ZunoTextStyles.displayMedium(
                        s.isPr ? colors.positive : colors.text,
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        await ref
                            .read(sessionRepositoryProvider)
                            .deleteSet(s.id);
                        await _load();
                      },
                      child: Text(
                        'DEL',
                        style: ZunoTextStyles.labelMono(colors.accentText),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: ZunoSpacing.s16),
          Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: _weightCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: UnitConverter.unitCode(_unit).toUpperCase(),
                  ),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Expanded(
                child: TextField(
                  controller: _repsCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'REPS'),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Expanded(
                child: TextField(
                  controller: _rirCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'RIR'),
                ),
              ),
            ],
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Row(
            children: <Widget>[
              Expanded(
                child: ZunoButton(
                  label: _formBroke ? 'FORM BROKE: YES' : 'FORM CLEAN',
                  variant: _formBroke
                      ? ZunoButtonVariant.primary
                      : ZunoButtonVariant.secondary,
                  onPressed: () => setState(() => _formBroke = !_formBroke),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Expanded(
                child: ZunoButton(
                  label: _isWarmup ? 'WARM-UP SET' : 'WORKING SET',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => setState(() => _isWarmup = !_isWarmup),
                ),
              ),
            ],
          ),
          const SizedBox(height: ZunoSpacing.s12),
          ZunoButton(label: 'SET DONE', onPressed: _logSet),
        ],
      ),
    );
  }
}
