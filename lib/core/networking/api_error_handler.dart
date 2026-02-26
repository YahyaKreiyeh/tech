import 'package:dio/dio.dart';

class ApiErrorHandler {
  ApiErrorHandler._();

  static String handle(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Request timed out. Please try again.';
      case DioExceptionType.connectionError:
        return 'Connection error. Please check your network.';
      case DioExceptionType.badCertificate:
        return 'Bad certificate.';
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        return 'Server responded with status code ${statusCode ?? 'unknown'}.';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.unknown:
        return exception.message ?? 'Unexpected network error.';
    }
  }
}
