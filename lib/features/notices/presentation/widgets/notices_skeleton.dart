import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';

/// Skeleton rows shown while the mock API's 5 second delay is running.
///
/// The row count is derived from the viewport so the placeholders cover the
/// whole page instead of stopping half way down.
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
    duration: const Duration(milliseconds: 950),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final baseColor = scheme.onSurface.withValues(alpha: 0.09);

    return LayoutBuilder(
      builder: (context, constraints) {
        final rowsToFill = (constraints.maxHeight / _rowPitch).ceil() + 2;
        final rowCount = math.max(widget.minimumRows, rowsToFill);

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final opacity = 0.45 + (0.55 * _controller.value);

            return ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.md),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rowCount,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (context, index) => Opacity(
                opacity: opacity,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Block(
                      width: AppSizes.leadingIcon,
                      height: AppSizes.leadingIcon,
                      color: baseColor,
                      radius: AppRadius.md,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Block(height: 12, color: baseColor),
                          const SizedBox(height: AppSpacing.sm),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: FractionallySizedBox(
                              widthFactor: 0.45,
                              child: _Block(height: 10, color: baseColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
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
