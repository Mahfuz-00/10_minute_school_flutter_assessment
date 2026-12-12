import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Every duration and curve the app animates with lives here, so the motion
/// stays consistent and can be dialled down in one place.
abstract final class AppMotion {
  static const Duration cardExpand = Duration(milliseconds: 300);
  static const Duration cardRead = Duration(milliseconds: 240);
  static const Duration badgePop = Duration(milliseconds: 300);
  static const Duration chipPop = Duration(milliseconds: 240);
  static const Duration shimmer = Duration(milliseconds: 1250);
  static const Duration listEntrance = Duration(milliseconds: 400);
  static const Duration listStagger = Duration(milliseconds: 45);
  static const Duration bulkStagger = Duration(milliseconds: 55);
  static const Duration stateEntrance = Duration(milliseconds: 320);
  static const Duration route = Duration(milliseconds: 320);
  static const Duration bodyFade = Duration(milliseconds: 200);

  static const Curve standard = Curves.easeOutCubic;

  /// Respect the platform "reduce motion" setting: durations collapse to zero
  /// and one-shot entrances jump straight to their end state.
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  static Duration resolves(BuildContext context, Duration duration) =>
      reduced(context) ? Duration.zero : duration;
}

/// Fades and lifts [child] into place once, delayed by [index] so a list reads
/// as a wave instead of a block.
class MotionEntrance extends StatefulWidget {
  const MotionEntrance({
    super.key,
    required this.index,
    required this.child,
    this.offsetY = 10,
  });

  final int index;
  final Widget child;
  final double offsetY;

  @override
  State<MotionEntrance> createState() => _MotionEntranceState();
}

class _MotionEntranceState extends State<MotionEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.listEntrance,
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.standard,
  );
  Timer? _timer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    if (AppMotion.reduced(context)) {
      _controller.value = 1;
      return;
    }

    _timer = Timer(AppMotion.listStagger * widget.index, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _curve,
      child: widget.child,
      builder: (context, child) => Opacity(
        key: const ValueKey('motionEntranceOpacity'),
        opacity: _curve.value,
        child: Transform.translate(
          offset: Offset(0, widget.offsetY * (1 - _curve.value)),
          child: child,
        ),
      ),
    );
  }
}

/// Plays a short scale bump whenever [trigger] changes value.
class PopOnChange extends StatefulWidget {
  const PopOnChange({
    super.key,
    required this.trigger,
    required this.child,
    this.peak = 1.16,
    this.duration = AppMotion.badgePop,
  });

  final Object? trigger;
  final Widget child;
  final double peak;
  final Duration duration;

  @override
  State<PopOnChange> createState() => _PopOnChangeState();
}

class _PopOnChangeState extends State<PopOnChange>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void didUpdateWidget(PopOnChange oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trigger != widget.trigger && !AppMotion.reduced(context)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final bump = math.sin(math.pi * _controller.value);
        return Transform.scale(
          scale: 1 + (widget.peak - 1) * bump,
          child: child,
        );
      },
    );
  }
}

/// Scales the tinted circle in and brings the copy in 40 ms behind it, used by
/// the empty and error states.
class StateEntrance extends StatefulWidget {
  const StateEntrance({super.key, required this.circle, required this.copy});

  final Widget circle;
  final Widget copy;

  @override
  State<StateEntrance> createState() => _StateEntranceState();
}

class _StateEntranceState extends State<StateEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.stateEntrance,
  );
  late final Animation<double> _circleCurve = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0, 0.85, curve: AppMotion.standard),
  );
  late final Animation<double> _copyCurve = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.15, 1, curve: AppMotion.standard),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    if (AppMotion.reduced(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FadeTransition(
          opacity: _circleCurve,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.86, end: 1).animate(_circleCurve),
            child: widget.circle,
          ),
        ),
        FadeTransition(
          opacity: _copyCurve,
          child: Transform.translate(
            offset: Offset(0, 8 * (1 - _copyCurve.value)),
            child: widget.copy,
          ),
        ),
      ],
    );
  }
}
