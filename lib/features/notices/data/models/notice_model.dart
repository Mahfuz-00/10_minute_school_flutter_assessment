import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_model.freezed.dart';

/// Wire shape of a notice coming from `GET /notices`.
///
/// JSON parsing is written by hand (see [NoticeModel.fromMap]) because
/// json_serializable's current releases require an analyzer newer than this
/// project's pinned Flutter SDK supports.
@freezed
abstract class NoticeModel with _$NoticeModel {
  const factory NoticeModel({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _NoticeModel;

  const NoticeModel._();

  factory NoticeModel.fromMap(Map<String, dynamic> json) => NoticeModel(
    id: json['id'] as String,
    category: json['category'] as String,
    titleEn: json['title_en'] as String,
    titleBn: json['title_bn'] as String,
    bodyEn: json['body_en'] as String,
    bodyBn: json['body_bn'] as String,
    publishedAt: json['published_at'] as String,
    isRead: json['is_read'] as bool? ?? false,
    attachmentUrl: json['attachment_url'] as String?,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    'id': id,
    'category': category,
    'title_en': titleEn,
    'title_bn': titleBn,
    'body_en': bodyEn,
    'body_bn': bodyBn,
    'published_at': publishedAt,
    'is_read': isRead,
    'attachment_url': attachmentUrl,
  };

  /// The mock API stores a time of day only, so the calendar date is resolved
  /// against the server clock the response was produced with.
  Notice toEntity({required DateTime serverTime, required bool isRead}) {
    final parts = publishedAt.split(':');
    var timestamp = DateTime(
      serverTime.year,
      serverTime.month,
      serverTime.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
    if (timestamp.isAfter(serverTime)) {
      timestamp = timestamp.subtract(const Duration(days: 1));
    }

    return Notice(
      id: id,
      category: NoticeCategory.fromRaw(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: timestamp,
      isRead: isRead,
      attachmentUrl: attachmentUrl,
    );
  }
}

/// Envelope of `GET /notices`.
@freezed
abstract class NoticesResponseModel with _$NoticesResponseModel {
  const factory NoticesResponseModel({
    required String serverTime,
    required List<NoticeModel> notices,
  }) = _NoticesResponseModel;

  const NoticesResponseModel._();

  factory NoticesResponseModel.fromMap(Map<String, dynamic> json) =>
      NoticesResponseModel(
        serverTime: json['server_time'] as String,
        notices: (json['notices'] as List<dynamic>? ?? const <dynamic>[])
            .map((item) => NoticeModel.fromMap(item as Map<String, dynamic>))
            .toList(growable: false),
      );
}
