import 'package:dio/dio.dart';
import 'package:tech/core/constants/app_strings.dart';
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
          title: AppStrings.errorTimeoutTitle,
          description: AppStrings.errorTimeoutDescription,
        );
      case DioExceptionType.connectionError:
        return const ApiErrorModel(
          status: 503,
          title: AppStrings.errorConnectionTitle,
          description: AppStrings.errorConnectionDescription,
        );
      case DioExceptionType.badCertificate:
        return const ApiErrorModel(
          status: 495,
          title: AppStrings.errorBadCertificateTitle,
          description: AppStrings.errorBadCertificateDescription,
        );
      case DioExceptionType.badResponse:
        return ApiErrorModel(
          status: statusCode,
          title: AppStrings.errorBadResponseTitle,
          description: responseMessage ?? _messageForStatusCode(statusCode),
        );
      case DioExceptionType.cancel:
        return const ApiErrorModel(
          status: 499,
          title: AppStrings.errorCancelledTitle,
          description: AppStrings.errorCancelledDescription,
        );
      case DioExceptionType.unknown:
        return ApiErrorModel(
          status: statusCode,
          title: AppStrings.errorUnexpectedTitle,
          description:
              responseMessage ??
              exception.message ??
              AppStrings.errorUnexpectedDescription,
        );
    }
  }

  static String _messageForStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return AppStrings.errorBadRequest;
      case 401:
      case 403:
        return AppStrings.errorUnauthorized;
      case 404:
        return AppStrings.errorNotFound;
      case 500:
      case 502:
      case 503:
        return AppStrings.errorServer;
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
