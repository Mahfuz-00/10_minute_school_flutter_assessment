import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import '../providers/notice_filter.dart';
import '../providers/notices_controller.dart';
import '../providers/notices_state.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notices_empty_view.dart';
import '../widgets/notices_error_view.dart';
import '../widgets/notices_skeleton.dart';
import '../widgets/unread_badge.dart';

class NoticesPage extends ConsumerWidget {
  const NoticesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(noticesControllerProvider);

    ref.listen<AsyncValue<NoticesState>>(noticesControllerProvider, (
      previous,
      next,
    ) {
      final message = next.value?.feedback;
      if (message == null) return;
      if (identical(previous?.value?.feedback, message)) return;
      _showFeedback(context, ref, message);
    });

    final state = asyncState.value;
    final unreadCount = ref.watch(unreadCountProvider);
    // While the skeletons are up (or the last load failed) there is nothing to
    // act on, so the badge and "Mark all read" wait for a loaded list.
    final isBusy = asyncState.isLoading;
    final hasLoadedList = !isBusy && !asyncState.hasError && state != null;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.md,
        title: Row(
          children: [
            Flexible(
              child: Text(
                context.tr('app_title'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (hasLoadedList) ...[
              const SizedBox(width: AppSpacing.sm),
              UnreadBadge(count: unreadCount),
            ],
          ],
        ),
        actions: [
          if (hasLoadedList && state.hasUnread)
            TextButton(
              onPressed: state.isMarkingAll
                  ? null
                  : () => ref
                        .read(noticesControllerProvider.notifier)
                        .markAllRead(),
              child: state.isMarkingAll
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(context.tr('mark_all_read')),
            ),
          IconButton(
            tooltip: context.tr('action_settings'),
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: asyncState.when(
          skipLoadingOnRefresh: false,
          loading: () => const NoticesSkeleton(),
          error: (error, _) => Padding(
            // The body starts below the app bar, so dropping its height at the
            // bottom keeps a full-screen state visually centred on the screen.
            padding: EdgeInsets.only(
              bottom: MediaQuery.paddingOf(context).top + kToolbarHeight,
            ),
            child: Center(
              child: NoticesErrorView(
                failure: error is Failure ? error : null,
                onRetry: () =>
                    ref.read(noticesControllerProvider.notifier).reload(),
              ),
            ),
          ),
          data: (_) => const _NoticesContent(),
        ),
      ),
    );
  }
}

class _NoticesContent extends ConsumerWidget {
  const _NoticesContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(visibleNoticesProvider);
    final filter = ref.watch(noticeFilterProvider);
    final state = ref.watch(noticesControllerProvider).value;
    final notifier = ref.read(noticesControllerProvider.notifier);

    final categories = <NoticeCategory>[
      for (final category in NoticeCategory.values)
        if (state?.notices.any((notice) => notice.category == category) ??
            false)
          category,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NoticeFilterBar(
          value: filter,
          categories: categories,
          onSelectFilter: (value) =>
              ref.read(noticeFilterProvider.notifier).select(value),
          onSelectCategory: (category) => category == null
              ? ref.read(noticeFilterProvider.notifier).clearCategory()
              : ref
                    .read(noticeFilterProvider.notifier)
                    .selectCategory(category),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: notifier.refresh,
            edgeOffset: AppSpacing.xs,
            child: notices.isEmpty
                ? _EmptyScrollable(
                    unreadOnly: filter.filter == NoticesFilter.unread,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      AppSpacing.xs,
                      AppSpacing.md,
                      AppSpacing.xxl,
                    ),
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: notices.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) {
                      final notice = notices[index];
                      return MotionEntrance(
                        key: ValueKey(notice.id),
                        index: index,
                        child: NoticeCard(
                          notice: notice,
                          expanded: state?.expandedId == notice.id,
                          pending: state?.isPending(notice.id) ?? false,
                          index: index,
                          bulkReadChange: state?.isMarkingAll ?? false,
                          onTap: () => notifier.openNotice(notice.id),
                          onSwipe: (markRead) {
                            if (markRead == notice.isRead) return;
                            notifier.toggleReadFromSwipe(notice.id);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class _EmptyScrollable extends StatelessWidget {
  const _EmptyScrollable({required this.unreadOnly});

  final bool unreadOnly;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: constraints.maxHeight,
            child: NoticesEmptyView(unreadOnly: unreadOnly),
          ),
        ],
      ),
    );
  }
}

void _showFeedback(
  BuildContext context,
  WidgetRef ref,
  FeedbackMessage message,
) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text(context.tr(message.messageKey)),
      duration: const Duration(seconds: 5),
      action: message.actionLabelKey == null
          ? null
          : SnackBarAction(
              label: context.tr(message.actionLabelKey!),
              onPressed: () => message.onAction?.call(),
            ),
    ),
  );

  WidgetsBinding.instance.addPostFrameCallback((_) {
    ref.read(noticesControllerProvider.notifier).clearFeedback();
  });
}
