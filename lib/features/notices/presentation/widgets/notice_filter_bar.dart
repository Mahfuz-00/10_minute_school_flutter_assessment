import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import '../providers/notice_filter.dart';
import '../utils/notice_formatting.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.value,
    required this.categories,
    required this.onSelectFilter,
    required this.onSelectCategory,
  });

  final NoticeFilterState value;
  final List<NoticeCategory> categories;
  final ValueChanged<NoticesFilter> onSelectFilter;
  final ValueChanged<NoticeCategory?> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          _FilterChip(
            label: context.tr('filter_all'),
            // One selection at a time: All only wins when no category is set.
            selected:
                value.filter == NoticesFilter.all && value.category == null,
            onSelected: (_) => onSelectFilter(NoticesFilter.all),
          ),
          _FilterChip(
            label: context.tr('filter_unread'),
            selected: value.filter == NoticesFilter.unread,
            onSelected: (_) => onSelectFilter(NoticesFilter.unread),
          ),
          for (final category in categories)
            _FilterChip(
              label: categoryLabel(context, category),
              selected: value.category == category,
              onSelected: (selected) =>
                  onSelectCategory(selected ? category : null),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return PopOnChange(
      trigger: selected,
      peak: 1.035,
      duration: AppMotion.chipPop,
      child: ChoiceChip(
        label: Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: selected ? scheme.onPrimary : scheme.onSurface,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        selected: selected,
        onSelected: onSelected,
        showCheckmark: false,
        selectedColor: scheme.primary,
        backgroundColor: scheme.surface,
        side: BorderSide(
          color: selected ? scheme.primary : scheme.outlineVariant,
        ),
        shape: const StadiumBorder(),
        labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      ),
    );
  }
}
