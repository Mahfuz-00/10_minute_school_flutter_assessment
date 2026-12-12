import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/error/failure.dart';
import 'package:notice_board/features/notices/data/datasources/notices_local_data_source.dart';
import 'package:notice_board/features/notices/data/datasources/notices_remote_data_source.dart';
import 'package:notice_board/features/notices/data/models/notice_model.dart';
import 'package:notice_board/features/notices/data/repositories/notices_repository_impl.dart';

void main() {
  late _FakeRemote remote;
  late _FakeLocal local;
  late NoticesRepositoryImpl repository;

  setUp(() {
    remote = _FakeRemote();
    local = _FakeLocal();
    repository = NoticesRepositoryImpl(remote: remote, local: local);
  });

  test(
    'saved read flags win over the server flag and newest comes first',
    () async {
      remote.models = [
        _model(id: 'n_old', time: '09:00:00', isRead: false),
        _model(id: 'n_new', time: '18:00:00', isRead: true),
      ];
      local.flags = {'n_new': false};

      final notices = await repository.getNotices();

      expect(notices.map((notice) => notice.id), ['n_new', 'n_old']);
      expect(
        notices.first.isRead,
        isFalse,
        reason: 'local flag overrides server',
      );
      expect(notices.last.isRead, isFalse);
    },
  );

  test(
    'setReadState persists the new flag after the server accepts it',
    () async {
      remote.models = [_model(id: 'n_1', time: '09:00:00', isRead: false)];
      await repository.getNotices();

      await repository.setReadState('n_1', true);

      expect(remote.writes, [('n_1', true)]);
      expect(local.flags['n_1'], isTrue);
    },
  );

  test(
    'setReadState does not touch local storage when the save fails',
    () async {
      remote.models = [_model(id: 'n_1', time: '09:00:00', isRead: false)];
      await repository.getNotices();
      remote.failWrites = true;

      expect(
        () => repository.setReadState('n_1', true),
        throwsA(isA<NetworkFailure>()),
      );
      await Future<void>.delayed(Duration.zero);
      expect(local.flags, isEmpty);
    },
  );

  test('markAllRead stores true for every notice that was fetched', () async {
    remote.models = [
      _model(id: 'n_1', time: '09:00:00', isRead: false),
      _model(id: 'n_2', time: '10:00:00', isRead: false),
    ];
    await repository.getNotices();

    final updated = await repository.markAllRead();

    expect(updated, 2);
    expect(local.flags, {'n_1': true, 'n_2': true});
  });

  test('clearSavedReadState empties local storage', () async {
    local.flags = {'n_1': true};

    await repository.clearSavedReadState();

    expect(local.flags, isEmpty);
  });
}

NoticeModel _model({
  required String id,
  required String time,
  required bool isRead,
}) => NoticeModel(
  id: id,
  category: 'general',
  titleEn: 'Title $id',
  titleBn: 'শিরোনাম $id',
  bodyEn: 'Body $id',
  bodyBn: 'বিস্তারিত $id',
  publishedAt: time,
  isRead: isRead,
);

class _FakeRemote implements NoticesRemoteDataSource {
  List<NoticeModel> models = [];
  final List<(String, bool)> writes = [];
  bool failWrites = false;

  @override
  Future<NoticesResponseModel> fetchNotices({bool unreadOnly = false}) async {
    return NoticesResponseModel(
      serverTime: DateTime.now().toIso8601String(),
      notices: unreadOnly
          ? models.where((model) => !model.isRead).toList()
          : models,
    );
  }

  @override
  Future<void> setReadState(String id, {required bool isRead}) async {
    if (failWrites) throw const NetworkFailure('offline');
    writes.add((id, isRead));
    models = models
        .map((model) => model.id == id ? model.copyWith(isRead: isRead) : model)
        .toList();
  }

  @override
  Future<int> markAllRead() async {
    if (failWrites) throw const NetworkFailure('offline');
    final updated = models.where((model) => !model.isRead).length;
    models = models.map((model) => model.copyWith(isRead: true)).toList();
    return updated;
  }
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
