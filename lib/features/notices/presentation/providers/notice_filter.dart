import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_filter.freezed.dart';
part 'notice_filter.g.dart';

enum NoticesFilter { all, unread }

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

  void select(NoticesFilter filter) {
    state = state.copyWith(filter: filter);
  }

  void selectCategory(NoticeCategory? category) {
    state = state.copyWith(category: category);
  }

  void clearCategory() {
    state = state.copyWith(category: null);
  }
}
