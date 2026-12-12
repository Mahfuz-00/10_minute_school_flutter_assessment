import '../repositories/notices_repository.dart';

class MarkAllNoticesRead {
  const MarkAllNoticesRead(this._repository);

  final NoticesRepository _repository;

  Future<int> call() => _repository.markAllRead();
}
