import 'package:dio/dio.dart';
import 'package:tech/core/networking/api_error_model.dart';

class ApiErrorHandler {
  ApiErrorHandler._();

  static ApiErrorModel handleToModel(DioException exception) {
    final statusCode = exception.response?.statusCode;
    final responseMessage = _extractMessage(exception.response?.data);

    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiErrorModel(
          status: 408,
          title: 'Timeout',
          description: 'Request timed out. Please try again.',
        );
      case DioExceptionType.connectionError:
        return const ApiErrorModel(
          status: 503,
          title: 'Connection Error',
          description: 'Please check your network connection and retry.',
        );
      case DioExceptionType.badCertificate:
        return const ApiErrorModel(
          status: 495,
          title: 'Bad Certificate',
          description: 'Could not establish a trusted secure connection.',
        );
      case DioExceptionType.badResponse:
        return ApiErrorModel(
          status: statusCode,
          title: 'Request Failed',
          description: responseMessage ?? _messageForStatusCode(statusCode),
        );
      case DioExceptionType.cancel:
        return const ApiErrorModel(
          status: 499,
          title: 'Cancelled',
          description: 'Request was cancelled.',
        );
      case DioExceptionType.unknown:
        return ApiErrorModel(
          status: statusCode,
          title: 'Unexpected Error',
          description:
              responseMessage ??
              exception.message ??
              'Unexpected network error.',
        );
    }
  }

  static String _messageForStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Invalid request. Please verify configuration and try again.';
      case 401:
      case 403:
        return 'Unauthorized request.';
      case 404:
        return 'Resource not found.';
      case 500:
      case 502:
      case 503:
        return 'Server error. Please try again later.';
      default:
        return 'Request failed with status code ${statusCode ?? 'unknown'}.';
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data == null) return null;
    if (data is String && data.trim().isNotEmpty) return data.trim();
    if (data is Map<String, dynamic>) {
      final error = data['error'];
      if (error is Map<String, dynamic>) {
        final nestedMessage = error['message'];
        if (nestedMessage is String && nestedMessage.trim().isNotEmpty) {
          return nestedMessage.trim();
        }
      }
      final message = data['message'];
      if (message is String && message.trim().isNotEmpty) {
        return message.trim();
      }
    }
    return null;
  }
}
