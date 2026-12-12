import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/notice.dart';

String categoryLabel(BuildContext context, NoticeCategory category) =>
    context.tr('category_${category.name}');

String noticeTitle(BuildContext context, Notice notice) =>
    Localizations.localeOf(context).languageCode == 'bn'
    ? notice.titleBn
    : notice.titleEn;

String noticeBody(BuildContext context, Notice notice) =>
    Localizations.localeOf(context).languageCode == 'bn'
    ? notice.bodyBn
    : notice.bodyEn;

/// "Just now", "12 min ago", "3 h ago", "Yesterday", or a weekday name.
String relativeTimeLabel(
  BuildContext context,
  DateTime publishedAt, {
  DateTime? now,
}) {
  final reference = now ?? DateTime.now();
  final diff = reference.difference(publishedAt);

  final sameDay =
      reference.year == publishedAt.year &&
      reference.month == publishedAt.month &&
      reference.day == publishedAt.day;

  if (sameDay) {
    if (diff.inMinutes < 1) return context.tr('relative_just_now');
    if (diff.inMinutes < 60) {
      return context.tr(
        'relative_minutes',
        args: <String>[localizedCount(context, diff.inMinutes)],
      );
    }
    return context.tr(
      'relative_hours',
      args: <String>[localizedCount(context, diff.inHours)],
    );
  }

  final yesterday = reference.subtract(const Duration(days: 1));
  final isYesterday =
      yesterday.year == publishedAt.year &&
      yesterday.month == publishedAt.month &&
      yesterday.day == publishedAt.day;

  if (isYesterday) return context.tr('relative_yesterday');

  return context.tr('weekday_${publishedAt.weekday}');
}

/// Bangla reads naturally with Bangla digits in counts.
String localizedCount(BuildContext context, int value) {
  if (Localizations.localeOf(context).languageCode != 'bn') return '$value';
  const digits = <String>['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
  return '$value'.split('').map((char) {
    final parsed = int.tryParse(char);
    return parsed == null ? char : digits[parsed];
  }).join();
}
