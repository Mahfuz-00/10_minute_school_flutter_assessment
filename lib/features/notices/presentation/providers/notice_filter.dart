import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_filter.freezed.dart';
part 'notice_filter.g.dart';

enum NoticesFilter { all, unread }

/// Exactly one chip is active at a time: All, Unread, or a single category.
@freezed
abstract class NoticeFilterState with _$NoticeFilterState {
  const factory NoticeFilterState({
    @Default(NoticesFilter.all) NoticesFilter filter,
    NoticeCategory? category,
  }) = _NoticeFilterState;
}

@Riverpod(keepAlive: true)
class NoticeFilter extends _$NoticeFilter {
  @override
  NoticeFilterState build() => const NoticeFilterState();

  /// Picking All or Unread drops any category selection.
  void select(NoticesFilter filter) {
    state = NoticeFilterState(filter: filter);
  }

  /// Picking a category shows every notice in it and clears All/Unread.
  /// Passing `null` (tapping the active category again) goes back to All.
  void selectCategory(NoticeCategory? category) {
    state = category == null
        ? const NoticeFilterState()
        : NoticeFilterState(category: category);
  }

  void clearCategory() => selectCategory(null);
}
