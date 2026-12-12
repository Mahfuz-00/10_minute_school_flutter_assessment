import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory {
  classes,
  exams,
  general;

  static NoticeCategory fromRaw(String raw) => switch (raw) {
    'classes' => NoticeCategory.classes,
    'exams' => NoticeCategory.exams,
    _ => NoticeCategory.general,
  };
}

@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _Notice;

  const Notice._();

  bool get hasAttachment => (attachmentUrl ?? '').isNotEmpty;
}
