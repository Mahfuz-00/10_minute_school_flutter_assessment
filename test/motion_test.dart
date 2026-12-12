import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/motion/app_motion.dart';
import 'package:notice_board/core/theme/app_theme.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_board/features/notices/presentation/widgets/notices_skeleton.dart';
// The public API only ships the widget wrapper, which loads translations
// asynchronously. The tests need them synchronously, so they use the same
// localization core the wrapper uses.
// ignore: implementation_imports
import 'package:easy_localization/src/localization.dart';
// ignore: implementation_imports
import 'package:easy_localization/src/translations.dart';

Map<String, dynamic> _readTranslations() {
  final raw = File('assets/translations/en.json').readAsStringSync();
  return jsonDecode(raw) as Map<String, dynamic>;
}

class _TestLocalizationDelegate extends LocalizationsDelegate<Localization> {
  const _TestLocalizationDelegate(this.translations);

  final Map<String, dynamic> translations;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<Localization> load(Locale locale) async {
    Localization.load(
      locale,
      translations: Translations(translations),
      fallbackTranslations: Translations(translations),
    );
    return Localization.instance;
  }

  @override
  bool shouldReload(_TestLocalizationDelegate old) => false;
}

late Map<String, dynamic> _translations;

/// A stable app shell: only the inner child is swapped between pumps, so each
/// animation starts from frame zero.
Widget _app(ValueListenable<Widget> child) => MaterialApp(
  theme: AppTheme.light(),
  locale: const Locale('en'),
  supportedLocales: const [Locale('en')],
  localizationsDelegates: [_TestLocalizationDelegate(_translations)],
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: 360,
        child: ValueListenableBuilder<Widget>(
          valueListenable: child,
          builder: (context, value, _) => value,
        ),
      ),
    ),
  ),
);

Future<ValueNotifier<Widget>> _pumpHost(WidgetTester tester) async {
  final child = ValueNotifier<Widget>(const SizedBox.shrink());
  await tester.pumpWidget(_app(child));
  await tester.pumpAndSettle();
  return child;
}

Notice _notice({required bool isRead}) => Notice(
  id: 'n_1',
  category: NoticeCategory.classes,
  titleEn: 'Class rescheduled',
  titleBn: 'ক্লাসের সময় পরিবর্তন',
  bodyEn: 'Math moves to 5 PM.',
  bodyBn: 'গণিত ৫টায় হবে।',
  publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
  isRead: isRead,
);

Widget _card({required bool isRead}) => NoticeCard(
  notice: _notice(isRead: isRead),
  expanded: false,
  pending: false,
  index: 0,
  bulkReadChange: false,
  onTap: () {},
  onSwipe: (_) {},
);

double _pillOpacity(WidgetTester tester) => tester
    .widget<Opacity>(find.byKey(const ValueKey('noticeCardPill')))
    .opacity;

double _entranceOpacity(WidgetTester tester) => tester
    .widget<Opacity>(find.byKey(const ValueKey('motionEntranceOpacity')))
    .opacity;

void main() {
  setUpAll(() {
    _translations = _readTranslations();
  });

  testWidgets('a notice fades its New badge out instead of snapping', (
    tester,
  ) async {
    final host = await _pumpHost(tester);

    host.value = _card(isRead: false);
    await tester.pump();
    expect(_pillOpacity(tester), 1.0);

    host.value = _card(isRead: true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 90));

    final mid = _pillOpacity(tester);
    expect(mid, lessThan(1.0), reason: 'the badge should be fading');
    expect(mid, greaterThan(0.0), reason: 'it should not be gone yet');

    await tester.pumpAndSettle();
    expect(_pillOpacity(tester), 0.0);
  });

  testWidgets('a notice fades its New badge in when it becomes unread', (
    tester,
  ) async {
    final host = await _pumpHost(tester);

    host.value = _card(isRead: true);
    await tester.pump();
    expect(_pillOpacity(tester), 0.0);

    host.value = _card(isRead: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 90));

    final mid = _pillOpacity(tester);
    expect(mid, greaterThan(0.0));
    expect(mid, lessThan(1.0));

    await tester.pumpAndSettle();
    expect(_pillOpacity(tester), 1.0);
  });

  testWidgets('rows rise into place on first build', (tester) async {
    final host = await _pumpHost(tester);

    host.value = const MotionEntrance(index: 0, child: Text('row'));
    await tester.pump();
    expect(_entranceOpacity(tester), 0.0);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump(const Duration(milliseconds: 200));

    final mid = _entranceOpacity(tester);
    expect(mid, greaterThan(0.0));
    expect(mid, lessThan(1.0));

    await tester.pumpAndSettle();
    expect(_entranceOpacity(tester), 1.0);
  });

  testWidgets('a later row waits for its turn in the wave', (tester) async {
    final host = await _pumpHost(tester);

    host.value = const MotionEntrance(index: 4, child: Text('row'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      _entranceOpacity(tester),
      0.0,
      reason: '4 * 45 ms has not elapsed yet',
    );

    // Move past the 180 ms delay, then let the animation finish.
    await tester.pump(const Duration(milliseconds: 120));
    await tester.pumpAndSettle();
    expect(_entranceOpacity(tester), 1.0);
  });

  testWidgets('the skeleton keeps a shimmer running', (tester) async {
    final host = await _pumpHost(tester);

    host.value = const SizedBox(height: 400, child: NoticesSkeleton());
    await tester.pump();

    expect(find.byType(ShaderMask), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 400));
    expect(
      tester.binding.hasScheduledFrame,
      isTrue,
      reason: 'the shimmer controller repeats, so frames keep coming',
    );
  });
}
