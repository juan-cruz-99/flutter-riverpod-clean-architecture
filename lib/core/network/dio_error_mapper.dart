import 'package:dio/dio.dart';

import '../errors/failures.dart';

/// Translates [DioException] errors into domain [Failure] instances.
abstract final class DioErrorMapper {
  /// Maps a [DioException] to a domain-friendly [Failure].
  static Failure map(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const NetworkFailure('Request timed out. Please try again.');
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        final serverMessage = _extractMessage(exception.response?.data);
        return ServerFailure(
          serverMessage ?? 'Server error (${statusCode ?? 'unknown'}).',
          statusCode: statusCode,
        );
      case DioExceptionType.cancel:
        return const UnexpectedFailure('Request was cancelled.');
      case DioExceptionType.badCertificate:
        return const NetworkFailure('Invalid SSL certificate.');
      case DioExceptionType.unknown:
        return const UnexpectedFailure();
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    }
    return null;
  }
}
