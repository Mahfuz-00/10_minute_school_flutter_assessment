import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/notices/data/datasources/mock_notices_api.dart';
import '../../features/notices/data/datasources/notices_local_data_source.dart';
import '../../features/notices/data/datasources/notices_remote_data_source.dart';
import '../../features/notices/data/repositories/notices_repository_impl.dart';
import '../../features/notices/domain/repositories/notices_repository.dart';
import '../../features/notices/domain/usecases/get_notices.dart';
import '../../features/notices/domain/usecases/mark_all_notices_read.dart';
import '../../features/notices/domain/usecases/set_notice_read_state.dart';
import '../config/app_config.dart';
import '../debug/debug_flags.dart';
import '../network/network_info.dart';

part 'providers.g.dart';

@Riverpod(keepAlive: true)
FlutterSecureStorage secureStorage(Ref ref) => const FlutterSecureStorage();

@Riverpod(keepAlive: true)
NetworkInfo networkInfo(Ref ref) => ConnectivityNetworkInfo(Connectivity());

@Riverpod(keepAlive: true)
NoticesLocalDataSource noticesLocalDataSource(Ref ref) =>
    SecureNoticesLocalDataSource(ref.watch(secureStorageProvider));

/// The whole "server" for this assessment: a Dio adapter backed by local JSON.
@Riverpod(keepAlive: true)
MockNoticesApi mockNoticesApi(Ref ref) => MockNoticesApi(
  loadDelay: AppConfig.loadDelay,
  saveDelay: AppConfig.saveDelay,
  control: ref.watch(debugFlagsProvider.notifier),
  local: ref.watch(noticesLocalDataSourceProvider),
);

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://mock.10minuteschool.local',
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
      responseType: ResponseType.json,
    ),
  );
  dio.httpClientAdapter = ref.watch(mockNoticesApiProvider);
  return dio;
}

@Riverpod(keepAlive: true)
NoticesRemoteDataSource noticesRemoteDataSource(Ref ref) =>
    DioNoticesRemoteDataSource(
      ref.watch(dioProvider),
      ref.watch(networkInfoProvider),
    );

@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) => NoticesRepositoryImpl(
  remote: ref.watch(noticesRemoteDataSourceProvider),
  local: ref.watch(noticesLocalDataSourceProvider),
);

@Riverpod(keepAlive: true)
GetNotices getNotices(Ref ref) =>
    GetNotices(ref.watch(noticesRepositoryProvider));

@Riverpod(keepAlive: true)
SetNoticeReadState setNoticeReadState(Ref ref) =>
    SetNoticeReadState(ref.watch(noticesRepositoryProvider));

@Riverpod(keepAlive: true)
MarkAllNoticesRead markAllNoticesRead(Ref ref) =>
    MarkAllNoticesRead(ref.watch(noticesRepositoryProvider));
