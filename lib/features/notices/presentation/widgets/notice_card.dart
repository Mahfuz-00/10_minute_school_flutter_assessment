import 'dart:async';
import 'dart:ui' show lerpDouble;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import '../utils/notice_formatting.dart';

class NoticeCard extends StatefulWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.pending,
    required this.index,
    required this.bulkReadChange,
    required this.onTap,
    required this.onSwipe,
  });

  final Notice notice;
  final bool expanded;

  /// A write is in flight for this notice, so taps are ignored.
  final bool pending;

  /// Position in the list, used to stagger a bulk "mark all read" wave.
  final int index;

  /// True while the controller is marking every notice read.
  final bool bulkReadChange;

  final VoidCallback onTap;

  /// `true` marks the notice read, `false` marks it unread.
  final ValueChanged<bool> onSwipe;

  @override
  State<NoticeCard> createState() => _NoticeCardState();
}

class _NoticeCardState extends State<NoticeCard>
    with SingleTickerProviderStateMixin {
  /// 0 = unread, 1 = read. Drives the accent, badge, tint and border so a read
  /// transition is one continuous movement instead of a jump.
  late final AnimationController _read = AnimationController(
    vsync: this,
    duration: AppMotion.cardRead,
    value: widget.notice.isRead ? 1 : 0,
  );
  Timer? _stagger;

  @override
  void didUpdateWidget(NoticeCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.notice.isRead != widget.notice.isRead) {
      _animateRead(widget.notice.isRead);
    }
  }

  void _animateRead(bool read) {
    _stagger?.cancel();
    final duration = AppMotion.resolves(context, AppMotion.cardRead);
    final delay = read && widget.bulkReadChange
        ? AppMotion.bulkStagger * widget.index
        : Duration.zero;

    if (delay == Duration.zero || AppMotion.reduced(context)) {
      _read.animateTo(
        read ? 1 : 0,
        duration: duration,
        curve: AppMotion.standard,
      );
      return;
    }

    _stagger = Timer(delay, () {
      if (!mounted) return;
      _read.animateTo(1, duration: duration, curve: AppMotion.standard);
    });
  }

  @override
  void dispose() {
    _stagger?.cancel();
    _read.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AnimatedBuilder(
      animation: _read,
      builder: (context, _) {
        final t = _read.value;
        final isRead = widget.notice.isRead;
        final pillFactor = (1 - t).clamp(0.0, 1.0);
        final accentWidth = lerpDouble(AppSizes.unreadBar, 0, t)!;
        final borderColor = Color.lerp(
          scheme.primary.withValues(alpha: 0.4),
          scheme.outlineVariant,
          t,
        )!;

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
                onTap: widget.pending ? null : widget.onTap,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CategoryAvatar(
                        category: widget.notice.category,
                        muted: t,
                      ),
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
                                    noticeTitle(context, widget.notice),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                          fontWeight: t > 0.5
                                              ? FontWeight.w500
                                              : FontWeight.w700,
                                          color: Color.lerp(
                                            scheme.onSurface,
                                            scheme.onSurfaceVariant,
                                            t,
                                          ),
                                        ),
                                  ),
                                ),
                                ClipRect(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    widthFactor: pillFactor,
                                    child: Opacity(
                                      key: const ValueKey('noticeCardPill'),
                                      opacity: pillFactor,
                                      child: Transform.scale(
                                        scale: 0.8 + (0.2 * pillFactor),
                                        alignment: Alignment.centerRight,
                                        child: const Padding(
                                          padding: EdgeInsets.only(
                                            left: AppSpacing.sm,
                                          ),
                                          child: _NewBadge(),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              '${relativeTimeLabel(context, widget.notice.publishedAt)}'
                              ' · ${categoryLabel(context, widget.notice.category)}',
                              style: theme.textTheme.bodySmall,
                            ),
                            AnimatedSize(
                              duration: AppMotion.resolves(
                                context,
                                AppMotion.cardExpand,
                              ),
                              curve: AppMotion.standard,
                              alignment: Alignment.topCenter,
                              child: widget.expanded
                                  ? TweenAnimationBuilder<double>(
                                      tween: Tween<double>(begin: 0, end: 1),
                                      duration: AppMotion.resolves(
                                        context,
                                        AppMotion.bodyFade,
                                      ),
                                      curve: AppMotion.standard,
                                      builder: (context, value, child) =>
                                          Opacity(opacity: value, child: child),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: AppSpacing.md),
                                          Text(
                                            noticeBody(context, widget.notice),
                                            style: theme.textTheme.bodyMedium,
                                          ),
                                          if (widget.notice.hasAttachment) ...[
                                            const SizedBox(
                                              height: AppSpacing.md,
                                            ),
                                            _AttachmentChip(
                                              url: widget.notice.attachmentUrl!,
                                            ),
                                          ],
                                        ],
                                      ),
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
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: SizedBox(
                  width: accentWidth,
                  child: ColoredBox(color: scheme.primary),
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
              '${noticeTitle(context, widget.notice)}',
          hint: widget.expanded
              ? context.tr('semantic_collapse')
              : context.tr('semantic_expand'),
          child: Dismissible(
            key: ValueKey('swipe-${widget.notice.id}'),
            direction: widget.pending
                ? DismissDirection.none
                : DismissDirection.horizontal,
            movementDuration: AppMotion.resolves(
              context,
              const Duration(milliseconds: 260),
            ),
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
                widget.onSwipe(true);
              } else if (direction == DismissDirection.endToStart) {
                widget.onSwipe(false);
              }
              return false;
            },
            child: card,
          ),
        );
      },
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

  /// 0 = unread styling, 1 = read styling.
  final double muted;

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
        color: Color.lerp(
          scheme.primaryContainer,
          scheme.primaryContainer.withValues(alpha: 0.4),
          muted,
        ),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(
        _icon,
        size: 20,
        color: Color.lerp(scheme.primary, AppColors.readFade(scheme), muted),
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
