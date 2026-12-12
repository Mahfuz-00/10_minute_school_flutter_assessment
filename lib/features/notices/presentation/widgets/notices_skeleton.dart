import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_spacing.dart';

/// Skeleton rows shown while the mock API's 5 second delay is running.
///
/// The row count is derived from the viewport so the placeholders cover the
/// whole page, and a highlight sweeps across them so the wait reads as motion
/// rather than a pulsing block.
class NoticesSkeleton extends StatefulWidget {
  const NoticesSkeleton({super.key, this.minimumRows = 6});

  final int minimumRows;

  @override
  State<NoticesSkeleton> createState() => _NoticesSkeletonState();
}

class _NoticesSkeletonState extends State<NoticesSkeleton>
    with SingleTickerProviderStateMixin {
  /// Height of one placeholder row plus the gap below it.
  static const double _rowPitch = 52;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.shimmer,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (!AppMotion.reduced(context)) _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Opaque tones so the sweep reads clearly on light and dark surfaces.
    final base = Color.alphaBlend(
      scheme.onSurface.withValues(alpha: 0.09),
      scheme.surface,
    );
    final highlight = Color.alphaBlend(
      scheme.onSurface.withValues(alpha: 0.03),
      scheme.surface,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final rowsToFill = (constraints.maxHeight / _rowPitch).ceil() + 2;
        final rowCount = math.max(widget.minimumRows, rowsToFill);

        final rows = ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.md),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: rowCount,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
          itemBuilder: (context, index) => Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Block(
                width: AppSizes.leadingIcon,
                height: AppSizes.leadingIcon,
                color: base,
                radius: AppRadius.md,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Block(height: 12, color: base),
                    const SizedBox(height: AppSpacing.sm),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: 0.45,
                        child: _Block(height: 10, color: base),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

        if (AppMotion.reduced(context)) return rows;

        return AnimatedBuilder(
          animation: _controller,
          child: rows,
          builder: (context, child) => ShaderMask(
            blendMode: BlendMode.srcATop,
            shaderCallback: (bounds) => LinearGradient(
              colors: [base, highlight, base],
              stops: const [0.25, 0.5, 0.75],
              transform: _SlidingGradient(_controller.value),
            ).createShader(bounds),
            child: child,
          ),
        );
      },
    );
  }
}

/// Slides the highlight from the left edge to the right edge of the list.
class _SlidingGradient extends GradientTransform {
  const _SlidingGradient(this.progress);

  final double progress;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(bounds.width * (progress * 3 - 1.5), 0, 0);
}

class _Block extends StatelessWidget {
  const _Block({
    required this.height,
    required this.color,
    this.width,
    this.radius = AppRadius.sm,
  });

  final double height;
  final double? width;
  final Color color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
