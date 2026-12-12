import '../repositories/notices_repository.dart';

class SetNoticeReadState {
  const SetNoticeReadState(this._repository);

  final NoticesRepository _repository;

  Future<void> call(String id, {required bool isRead}) =>
      _repository.setReadState(id, isRead);
}
