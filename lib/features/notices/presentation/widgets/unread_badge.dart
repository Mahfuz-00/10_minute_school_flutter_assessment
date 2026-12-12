import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../utils/notice_formatting.dart';

/// Unread count pill in the app bar.
class UnreadBadge extends StatelessWidget {
  const UnreadBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = switch (count) {
      0 => context.tr('unread_badge_zero'),
      1 => context.tr('unread_badge_one'),
      _ => context.tr(
        'unread_badge',
        args: <String>[localizedCount(context, count)],
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: count == 0
            ? scheme.surfaceContainerHighest
            : scheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            count == 0 ? Icons.check_circle_outline : Icons.circle,
            size: count == 0 ? 14 : 8,
            color: count == 0 ? scheme.onSurfaceVariant : scheme.primary,
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: count == 0 ? scheme.onSurfaceVariant : scheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
