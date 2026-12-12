import 'package:dio/dio.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../models/notice_model.dart';

abstract interface class NoticesRemoteDataSource {
  Future<NoticesResponseModel> fetchNotices({bool unreadOnly = false});

  Future<void> setReadState(String id, {required bool isRead});

  Future<int> markAllRead();
}

class DioNoticesRemoteDataSource implements NoticesRemoteDataSource {
  DioNoticesRemoteDataSource(this._dio, this._networkInfo);

  final Dio _dio;
  final NetworkInfo _networkInfo;

  @override
  Future<NoticesResponseModel> fetchNotices({bool unreadOnly = false}) async {
    if (!await _networkInfo.isConnected) {
      throw const NetworkFailure('Device is offline');
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConfig.noticesPath,
        queryParameters: unreadOnly ? const {'filter': 'unread'} : null,
      );
      return NoticesResponseModel.fromMap(response.data ?? const {});
    } on DioException catch (error) {
      throw error.toFailure();
    }
  }

  @override
  Future<void> setReadState(String id, {required bool isRead}) async {
    if (!await _networkInfo.isConnected) {
      throw const NetworkFailure('Device is offline');
    }

    try {
      await _dio.post<Map<String, dynamic>>(
        '${AppConfig.noticesPath}/$id/${isRead ? 'read' : 'unread'}',
      );
    } on DioException catch (error) {
      throw error.toFailure();
    }
  }

  @override
  Future<int> markAllRead() async {
    if (!await _networkInfo.isConnected) {
      throw const NetworkFailure('Device is offline');
    }

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '${AppConfig.noticesPath}/read-all',
      );
      return response.data?['updated'] as int? ?? 0;
    } on DioException catch (error) {
      throw error.toFailure();
    }
  }
}
