import 'package:dio/dio.dart';

import '../constants/api_constants.dart';
import '../errors/app_exception.dart';

class DioClient {
  DioClient() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  late final Dio _dio;

  Dio get dio => _dio;

  AppException mapError(Object error) {
    if (error is AppException) return error;
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return NetworkException('Request timed out. Please try again.');
        case DioExceptionType.connectionError:
          return NetworkException();
        default:
          final message = error.response?.data?.toString();
          return NetworkException(
            message != null && message.isNotEmpty
                ? 'Server error: $message'
                : null,
          );
      }
    }
    return AppException(error.toString());
  }
}
