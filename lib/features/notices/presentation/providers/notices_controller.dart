import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/notice.dart';
import 'notice_filter.dart';
import 'notices_state.dart';

part 'notices_controller.g.dart';

@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  @override
  Future<NoticesState> build() async {
    final notices = await ref.watch(getNoticesProvider)();
    return NoticesState(notices: notices);
  }

  /// Full reload that shows the skeletons again (used by Retry).
  Future<void> reload() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final notices = await ref.read(getNoticesProvider)();
      return NoticesState(notices: notices);
    });
  }

  /// Pull to refresh. Keeps the current list on screen and reports a failure
  /// through a snackbar instead of blanking the board.
  Future<void> refresh() async {
    final previous = state.value;
    if (previous == null) {
      return reload();
    }

    try {
      final notices = await ref.read(getNoticesProvider)();
      state = AsyncValue.data(
        previous.copyWith(notices: notices, expandedId: null, feedback: null),
      );
    } on Failure {
      state = AsyncValue.data(
        previous.copyWith(
          feedback: FeedbackMessage(
            messageKey: 'error_generic',
            actionLabelKey: 'action_retry',
            onAction: refresh,
          ),
        ),
      );
    }
  }

  /// Expands a notice in place and marks it read straight away.
  Future<void> openNotice(String id) async {
    final current = state.value;
    if (current == null) return;

    if (current.expandedId == id) {
      state = AsyncValue.data(current.copyWith(expandedId: null));
      return;
    }

    final notice = _find(current.notices, id);
    if (notice == null) return;

    state = AsyncValue.data(current.copyWith(expandedId: id, feedback: null));

    if (!notice.isRead) {
      await _writeReadState(id, isRead: true);
    }
  }

  Future<void> toggleReadFromSwipe(String id) async {
    final current = state.value;
    if (current == null) return;

    final notice = _find(current.notices, id);
    if (notice == null) return;

    await _writeReadState(id, isRead: !notice.isRead, announceSuccess: true);
  }

  Future<void> markAllRead() async {
    final current = state.value;
    if (current == null || current.isMarkingAll || !current.hasUnread) return;

    final snapshot = current.notices;
    state = AsyncValue.data(
      current.copyWith(
        notices: current.notices
            .map((notice) => notice.copyWith(isRead: true))
            .toList(growable: false),
        isMarkingAll: true,
        feedback: null,
      ),
    );

    try {
      await ref.read(markAllNoticesReadProvider)();
      final after = state.value;
      if (after == null) return;
      state = AsyncValue.data(
        after.copyWith(
          isMarkingAll: false,
          feedback: const FeedbackMessage(messageKey: 'snackbar_marked_all'),
        ),
      );
    } on Failure {
      final after = state.value;
      if (after == null) return;
      state = AsyncValue.data(
        after.copyWith(
          notices: snapshot,
          isMarkingAll: false,
          feedback: FeedbackMessage(
            messageKey: 'snackbar_read_all_failed',
            actionLabelKey: 'action_retry',
            onAction: markAllRead,
          ),
        ),
      );
    }
  }

  void clearFeedback() {
    final current = state.value;
    if (current?.feedback == null) return;
    state = AsyncValue.data(current!.copyWith(feedback: null));
  }

  /// Optimistic single-notice write with rollback. Pending ids block double
  /// taps so one card cannot fire two writes at once.
  Future<void> _writeReadState(
    String id, {
    required bool isRead,
    bool announceSuccess = false,
  }) async {
    final current = state.value;
    if (current == null || current.pendingIds.contains(id)) return;

    final notice = _find(current.notices, id);
    if (notice == null || notice.isRead == isRead) return;

    final previousIsRead = notice.isRead;
    state = AsyncValue.data(
      current.copyWith(
        notices: _withReadState(current.notices, id, isRead),
        pendingIds: <String>{...current.pendingIds, id},
        feedback: null,
      ),
    );

    try {
      await ref.read(setNoticeReadStateProvider)(id, isRead: isRead);
      final after = state.value;
      if (after == null) return;
      state = AsyncValue.data(
        after.copyWith(
          pendingIds: <String>{...after.pendingIds}..remove(id),
          feedback: announceSuccess
              ? FeedbackMessage(
                  messageKey: isRead
                      ? 'snackbar_marked_read'
                      : 'snackbar_marked_unread',
                  actionLabelKey: 'action_undo',
                  onAction: () => _writeReadState(id, isRead: previousIsRead),
                )
              : null,
        ),
      );
    } on Failure {
      final after = state.value;
      if (after == null) return;
      state = AsyncValue.data(
        after.copyWith(
          notices: _withReadState(after.notices, id, previousIsRead),
          pendingIds: <String>{...after.pendingIds}..remove(id),
          feedback: FeedbackMessage(
            messageKey: isRead
                ? 'snackbar_read_failed'
                : 'snackbar_unread_failed',
            actionLabelKey: 'action_retry',
            onAction: () => _writeReadState(id, isRead: isRead),
          ),
        ),
      );
    }
  }

  List<Notice> _withReadState(List<Notice> notices, String id, bool isRead) {
    return notices
        .map(
          (notice) =>
              notice.id == id ? notice.copyWith(isRead: isRead) : notice,
        )
        .toList(growable: false);
  }

  Notice? _find(List<Notice> notices, String id) {
    for (final notice in notices) {
      if (notice.id == id) return notice;
    }
    return null;
  }
}

/// The list after All/Unread and category filters are applied.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final data = ref.watch(noticesControllerProvider).value;
  final filter = ref.watch(noticeFilterProvider);
  if (data == null) return const <Notice>[];

  return data.notices
      .where(
        (notice) =>
            (filter.filter == NoticesFilter.all || !notice.isRead) &&
            (filter.category == null || notice.category == filter.category),
      )
      .toList(growable: false);
}

@riverpod
int unreadCount(Ref ref) =>
    ref.watch(noticesControllerProvider).value?.unreadCount ?? 0;
