import 'package:dio/dio.dart';

/// Domain level failures. The presentation layer only ever sees these,
/// never a [DioException].
sealed class Failure implements Exception {
  const Failure(this.debugMessage);

  final String? debugMessage;

  @override
  String toString() => '$runtimeType(${debugMessage ?? ''})';
}

/// No usable connection.
final class NetworkFailure extends Failure {
  const NetworkFailure([super.debugMessage]);
}

/// The mock backend answered with an error status.
final class ServerFailure extends Failure {
  const ServerFailure([super.debugMessage]);
}

/// Anything we did not anticipate.
final class UnknownFailure extends Failure {
  const UnknownFailure([super.debugMessage]);
}

extension DioFailureMapper on DioException {
  Failure toFailure() {
    switch (type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.transformTimeout:
        return NetworkFailure(message);
      case DioExceptionType.badResponse:
        return ServerFailure(message);
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        return UnknownFailure(message);
    }
  }
}
