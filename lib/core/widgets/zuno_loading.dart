import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';

/// Row of 5 dots lighting in sequence with Racing Red leading (1.2s loop).
final class DotScanner extends StatefulWidget {
  const DotScanner({
    super.key,
    this.pitch = ZunoDotMetrics.pitch,
    this.dotDiameter = ZunoDotMetrics.dotLarge,
  });

  static const Duration cycleDuration = Duration(milliseconds: 1200);
  static const int dotCount = 5;

  final double pitch;
  final double dotDiameter;

  @override
  State<DotScanner> createState() => _DotScannerState();
}

final class _DotScannerState extends State<DotScanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: DotScanner.cycleDuration,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (ZunoMotion.reduceMotionOf(context)) {
      _controller.stop();
      _controller.value = 0.5;
    } else if (!_controller.isAnimating) {
      unawaited(_controller.repeat());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final head =
            (_controller.value * DotScanner.dotCount).floor() %
            DotScanner.dotCount;
        final dots = <DotCell>[
          for (var i = 0; i < DotScanner.dotCount; i++)
            _cellFor(i, head, colors),
        ];
        return DotMatrixView(
          columns: DotScanner.dotCount,
          rows: 1,
          pitch: widget.pitch,
          dots: dots,
          semanticLabel: 'Loading',
        );
      },
    );
  }

  DotCell _cellFor(int index, int head, ZunoColors colors) {
    final trailDistance =
        (head - index + DotScanner.dotCount) % DotScanner.dotCount;
    if (trailDistance == 0) {
      return DotCell(
        col: index,
        row: 0,
        color: colors.accent,
        diameter: widget.dotDiameter,
      );
    }
    if (trailDistance == 1) {
      return DotCell(
        col: index,
        row: 0,
        color: colors.text,
        diameter: ZunoDotMetrics.dotMedium,
        opacity: 0.75,
      );
    }
    if (trailDistance == 2) {
      return DotCell(
        col: index,
        row: 0,
        color: colors.textSecondary,
        diameter: ZunoDotMetrics.dotSmall,
        opacity: 0.45,
      );
    }
    return DotCell(
      col: index,
      row: 0,
      color: colors.dotIdle,
      diameter: ZunoDotMetrics.dotSmall,
      opacity: 0.35,
    );
  }
}

/// Anti-flicker wrapper: shows [DotScanner] only after 300ms of waiting and
/// keeps it visible at least 400ms once shown (docs/spec/03-design.md).
final class DelayedDotScanner extends StatefulWidget {
  const DelayedDotScanner({
    super.key,
    required this.isLoading,
    this.showDelay = const Duration(milliseconds: 300),
    this.minVisible = const Duration(milliseconds: 400),
  });

  final bool isLoading;
  final Duration showDelay;
  final Duration minVisible;

  @override
  State<DelayedDotScanner> createState() => _DelayedDotScannerState();
}

final class _DelayedDotScannerState extends State<DelayedDotScanner> {
  Timer? _showTimer;
  Timer? _hideTimer;
  DateTime? _shownAt;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    if (widget.isLoading) {
      _scheduleShow();
    }
  }

  @override
  void didUpdateWidget(covariant DelayedDotScanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLoading == oldWidget.isLoading) {
      return;
    }
    if (widget.isLoading) {
      _hideTimer?.cancel();
      if (!_visible) {
        _scheduleShow();
      }
    } else {
      _showTimer?.cancel();
      if (_visible) {
        final elapsed = _shownAt == null
            ? widget.minVisible
            : DateTime.now().difference(_shownAt!);
        final remaining = widget.minVisible - elapsed;
        if (remaining <= Duration.zero) {
          setState(() => _visible = false);
        } else {
          _hideTimer = Timer(remaining, () {
            if (mounted) {
              setState(() => _visible = false);
            }
          });
        }
      }
    }
  }

  void _scheduleShow() {
    _showTimer?.cancel();
    _showTimer = Timer(widget.showDelay, () {
      if (mounted && widget.isLoading) {
        setState(() {
          _visible = true;
          _shownAt = DateTime.now();
        });
      }
    });
  }

  @override
  void dispose() {
    _showTimer?.cancel();
    _hideTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) {
      return const SizedBox.shrink();
    }
    return const DotScanner();
  }
}

/// Dot-grid skeleton card placeholder (zero gray bars, zero shimmer sweep).
final class DotGridSkeleton extends StatelessWidget {
  const DotGridSkeleton({super.key, this.height = 72});

  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: ZunoRadius.mdBorder,
        border: Border.all(
          color: colors.line,
          width: ZunoSpacing.borderHairline,
        ),
      ),
      child: ClipRRect(
        borderRadius: ZunoRadius.mdBorder,
        child: const DotGridBackdrop(opacity: 0.06),
      ),
    );
  }
}

/// Row of dots filling left to right for known progress (0.0 to 1.0).
final class DotProgressRow extends StatelessWidget {
  const DotProgressRow({
    super.key,
    required this.progress,
    this.dotCount = 12,
    this.pitch = ZunoDotMetrics.pitch,
    this.highlightLeading = true,
  });

  final double progress;
  final int dotCount;
  final double pitch;
  final bool highlightLeading;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final clamped = progress.clamp(0.0, 1.0);
    final filled = (clamped * dotCount).round();
    final dots = <DotCell>[
      for (var i = 0; i < dotCount; i++)
        DotCell(
          col: i,
          row: 0,
          diameter: i < filled
              ? ZunoDotMetrics.dotLarge
              : ZunoDotMetrics.dotSmall,
          color: i < filled
              ? (highlightLeading && i == filled - 1
                    ? colors.accent
                    : colors.text)
              : colors.dotIdle,
          opacity: i < filled ? 1.0 : 0.45,
        ),
    ];
    return DotMatrixView(
      columns: dotCount,
      rows: 1,
      pitch: pitch,
      dots: dots,
      semanticLabel: '${(clamped * 100).round()} percent complete',
    );
  }
}
