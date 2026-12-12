import '../entities/notice.dart';

/// The only contract the presentation layer knows about.
abstract interface class NoticesRepository {
  /// All notices, newest first, with read flags restored from local storage.
  Future<List<Notice>> getNotices();

  /// Persists a single read flag optimistically on the server, then locally.
  Future<void> setReadState(String id, bool isRead);

  /// Marks every notice as read and returns how many changed.
  Future<int> markAllRead();

  /// Clears locally stored read flags (used by the debug panel).
  Future<void> clearSavedReadState();
}
