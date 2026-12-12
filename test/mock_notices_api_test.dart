import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/debug/debug_flags.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notices_api.dart';
import 'package:notice_board/features/notices/data/datasources/notices_local_data_source.dart';

const String _asset = '''
{
  "notices": [
    {
      "id": "n_1",
      "category": "classes",
      "title_en": "Class rescheduled",
      "title_bn": "ক্লাসের সময় পরিবর্তন",
      "body_en": "Math moves to 5 PM.",
      "body_bn": "গণিত ৫টায় হবে।",
      "published_at": "09:45:00",
      "is_read": false,
      "attachment_url": null
    },
    {
      "id": "n_2",
      "category": "exams",
      "title_en": "Exam reminder",
      "title_bn": "পরীক্ষার অনুস্মারক",
      "body_en": "Model test tomorrow.",
      "body_bn": "আগামীকাল মডেল টেস্ট।",
      "published_at": "16:00:01",
      "is_read": true,
      "attachment_url": "https://example.com/routine"
    }
  ]
}
''';

void main() {
  late _FakeFlags flags;
  late _FakeLocal local;
  late Dio dio;

  setUp(() {
    flags = _FakeFlags();
    local = _FakeLocal();
    local.flags = {'n_1': true};

    final api = MockNoticesApi(
      loadDelay: Duration.zero,
      saveDelay: Duration.zero,
      control: flags,
      local: local,
      bundle: _FakeBundle(_asset),
    );

    dio = Dio(BaseOptions(baseUrl: 'https://mock.local'))
      ..httpClientAdapter = api;
  });

  test('GET /notices hydrates read flags from local storage', () async {
    final response = await dio.get<Map<String, dynamic>>('/notices');
    final notices = response.data!['notices'] as List<dynamic>;

    expect(notices, hasLength(2));
    expect(notices.first['is_read'], isTrue, reason: 'local flag wins');
    expect(response.data!['server_time'], isA<String>());
  });

  test('GET /notices?filter=unread only returns unread notices', () async {
    local.flags = {};
    final response = await dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: {'filter': 'unread'},
    );

    final notices = response.data!['notices'] as List<dynamic>;
    expect(notices, hasLength(1));
    expect(notices.single['id'], 'n_1');
  });

  test('a successful POST is reflected by the next GET', () async {
    local.flags = {};
    await dio.post<Map<String, dynamic>>('/notices/n_1/read');

    final response = await dio.get<Map<String, dynamic>>('/notices');
    final notices = response.data!['notices'] as List<dynamic>;

    expect(notices.first['is_read'], isTrue);
  });

  test('read-all reports how many notices changed', () async {
    local.flags = {};
    final response = await dio.post<Map<String, dynamic>>('/notices/read-all');

    expect(response.data!['updated'], 1);
  });

  test('fail loads keeps failing until the switch is turned off', () async {
    flags.failLoad = true;

    await expectLater(
      dio.get<Map<String, dynamic>>('/notices'),
      throwsA(
        isA<DioException>().having(
          (error) => error.type,
          'type',
          DioExceptionType.connectionError,
        ),
      ),
    );

    // Sticky: a second request still fails, so the error state can be inspected.
    await expectLater(
      dio.get<Map<String, dynamic>>('/notices'),
      throwsA(isA<DioException>()),
    );

    flags.failLoad = false;
    final response = await dio.get<Map<String, dynamic>>('/notices');
    expect(response.statusCode, 200);
  });

  test('fail next save leaves the stored read state untouched', () async {
    local.flags = {};
    flags.failNextSave = true;

    await expectLater(
      dio.post<Map<String, dynamic>>('/notices/n_1/read'),
      throwsA(isA<DioException>()),
    );

    expect(flags.failNextSave, isFalse, reason: 'only the next save fails');

    final response = await dio.get<Map<String, dynamic>>('/notices');
    final notices = response.data!['notices'] as List<dynamic>;
    expect(notices.first['is_read'], isFalse);
  });

  test('returnEmpty produces an empty list', () async {
    flags.returnEmpty = true;

    final response = await dio.get<Map<String, dynamic>>('/notices');

    expect(response.data!['notices'], isEmpty);
  });
}

class _FakeFlags implements MockApiControl {
  @override
  bool failLoad = false;

  @override
  bool failNextSave = false;

  @override
  bool returnEmpty = false;

  @override
  void consumeSaveFailure() => failNextSave = false;
}

class _FakeLocal implements NoticesLocalDataSource {
  Map<String, bool> flags = {};

  @override
  Future<void> clear() async => flags = {};

  @override
  Future<Map<String, bool>> readFlags() async => Map<String, bool>.of(flags);

  @override
  Future<void> writeFlags(Map<String, bool> value) async =>
      flags = Map<String, bool>.of(value);
}

class _FakeBundle extends CachingAssetBundle {
  _FakeBundle(this.contents);

  final String contents;

  @override
  Future<ByteData> load(String key) async {
    final bytes = Uint8List.fromList(utf8.encode(contents));
    return ByteData.view(bytes.buffer);
  }
}
