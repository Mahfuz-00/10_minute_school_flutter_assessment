import '../entities/notice.dart';
import '../repositories/notices_repository.dart';

class GetNotices {
  const GetNotices(this._repository);

  final NoticesRepository _repository;

  Future<List<Notice>> call() => _repository.getNotices();
}
