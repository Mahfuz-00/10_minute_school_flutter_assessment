import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import '../datasources/notices_local_data_source.dart';
import '../datasources/notices_remote_data_source.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required NoticesRemoteDataSource remote,
    required NoticesLocalDataSource local,
  }) : _remote = remote,
       _local = local;

  final NoticesRemoteDataSource _remote;
  final NoticesLocalDataSource _local;

  /// Ids of the most recent successful fetch, so "mark all read" can persist
  /// flags without a second round trip.
  List<String> _knownIds = const <String>[];

  @override
  Future<List<Notice>> getNotices() async {
    final response = await _remote.fetchNotices();
    final serverTime = DateTime.parse(response.serverTime).toLocal();
    final savedFlags = await _local.readFlags();

    final notices = response.notices
        .map(
          (model) => model.toEntity(
            serverTime: serverTime,
            isRead: savedFlags[model.id] ?? model.isRead,
          ),
        )
        .toList();

    notices.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    _knownIds = notices.map((notice) => notice.id).toList(growable: false);
    return notices;
  }

  @override
  Future<void> setReadState(String id, bool isRead) async {
    await _remote.setReadState(id, isRead: isRead);

    final flags = await _local.readFlags();
    flags[id] = isRead;
    await _local.writeFlags(flags);
  }

  @override
  Future<int> markAllRead() async {
    final updated = await _remote.markAllRead();

    final flags = await _local.readFlags();
    for (final id in _knownIds) {
      flags[id] = true;
    }
    await _local.writeFlags(flags);

    return updated;
  }

  @override
  Future<void> clearSavedReadState() => _local.clear();
}
