import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notices_state.freezed.dart';

/// A one-shot message the UI turns into a snackbar. It carries an optional
/// action so a failed optimistic write can offer "Retry".
@freezed
abstract class FeedbackMessage with _$FeedbackMessage {
  const factory FeedbackMessage({
    required String messageKey,
    String? actionLabelKey,
    void Function()? onAction,
  }) = _FeedbackMessage;
}

@freezed
abstract class NoticesState with _$NoticesState {
  const factory NoticesState({
    required List<Notice> notices,
    String? expandedId,
    @Default(<String>{}) Set<String> pendingIds,
    @Default(false) bool isMarkingAll,
    FeedbackMessage? feedback,
  }) = _NoticesState;

  const NoticesState._();

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  bool get hasUnread => unreadCount > 0;

  bool isPending(String id) => pendingIds.contains(id);
}
