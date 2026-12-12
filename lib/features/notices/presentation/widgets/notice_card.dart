import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import '../utils/notice_formatting.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.pending,
    required this.onTap,
    required this.onSwipe,
  });

  final Notice notice;
  final bool expanded;

  /// A write is in flight for this notice, so taps are ignored.
  final bool pending;
  final VoidCallback onTap;

  /// `true` marks the notice read, `false` marks it unread.
  final ValueChanged<bool> onSwipe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isRead = notice.isRead;
    final borderColor = isRead
        ? scheme.outlineVariant
        : scheme.primary.withValues(alpha: 0.4);

    final card = Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          InkWell(
            onTap: pending ? null : onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CategoryAvatar(category: notice.category, muted: isRead),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                noticeTitle(context, notice),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: isRead
                                      ? FontWeight.w500
                                      : FontWeight.w700,
                                  color: isRead
                                      ? scheme.onSurfaceVariant
                                      : scheme.onSurface,
                                ),
                              ),
                            ),
                            if (!isRead) ...[
                              const SizedBox(width: AppSpacing.sm),
                              const _NewBadge(),
                            ],
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${relativeTimeLabel(context, notice.publishedAt)}'
                          ' · ${categoryLabel(context, notice.category)}',
                          style: theme.textTheme.bodySmall,
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                          alignment: Alignment.topCenter,
                          child: expanded
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: AppSpacing.md),
                                    Text(
                                      noticeBody(context, notice),
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                    if (notice.hasAttachment) ...[
                                      const SizedBox(height: AppSpacing.md),
                                      _AttachmentChip(
                                        url: notice.attachmentUrl!,
                                      ),
                                    ],
                                  ],
                                )
                              : const SizedBox(width: double.infinity),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (!isRead)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: AppSizes.unreadBar,
                color: scheme.primary,
              ),
            ),
        ],
      ),
    );

    return Semantics(
      container: true,
      button: true,
      label:
          '${isRead ? context.tr('semantic_read') : context.tr('semantic_unread')}: '
          '${noticeTitle(context, notice)}',
      hint: expanded
          ? context.tr('semantic_collapse')
          : context.tr('semantic_expand'),
      child: Dismissible(
        key: ValueKey('swipe-${notice.id}'),
        direction: pending
            ? DismissDirection.none
            : DismissDirection.horizontal,
        background: _SwipeBackground(
          alignment: Alignment.centerLeft,
          color: scheme.primary,
          icon: Icons.mark_email_read_outlined,
          label: context.tr('action_mark_read'),
        ),
        secondaryBackground: _SwipeBackground(
          alignment: Alignment.centerRight,
          color: scheme.secondary,
          icon: Icons.mark_email_unread_outlined,
          label: context.tr('action_mark_unread'),
        ),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd) {
            onSwipe(true);
          } else if (direction == DismissDirection.endToStart) {
            onSwipe(false);
          }
          return false;
        },
        child: card,
      ),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 2,
      ),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppSizes.badgeDot - 2,
            height: AppSizes.badgeDot - 2,
            decoration: BoxDecoration(
              color: scheme.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            context.tr('badge_new'),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: scheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryAvatar extends StatelessWidget {
  const _CategoryAvatar({required this.category, required this.muted});

  final NoticeCategory category;
  final bool muted;

  IconData get _icon => switch (category) {
    NoticeCategory.classes => Icons.videocam_rounded,
    NoticeCategory.exams => Icons.assignment_rounded,
    NoticeCategory.general => Icons.campaign_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: AppSizes.leadingIcon,
      height: AppSizes.leadingIcon,
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: muted ? 0.4 : 1),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(
        _icon,
        size: 20,
        color: muted ? AppColors.readFade(scheme) : scheme.primary,
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final host = Uri.tryParse(url)?.host ?? url;

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      onTap: () async {
        await Clipboard.setData(ClipboardData(text: url));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(context.tr('snackbar_link_copied'))),
          );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: scheme.primaryContainer.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.link_rounded, size: 16, color: scheme.primary),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                '${context.tr('attachment_chip')} · $host',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.alignment,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Alignment alignment;
  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: AppSpacing.sm),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
