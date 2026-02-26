import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:tech/core/networking/api_constants.dart';
import 'package:tech/core/networking/api_error_handler.dart';
import 'package:tech/core/networking/api_error_model.dart';

class DioFactory {
  DioFactory._();

  static String? _authToken;
  static String _acceptLanguage = 'en';

  static void setAuthToken(String? token) {
    _authToken = (token != null && token.isNotEmpty) ? token : null;
  }

  static void setAcceptLanguage(String? languageTag) {
    if (languageTag == null || languageTag.trim().isEmpty) return;
    _acceptLanguage = languageTag;
  }

  static Dio create({String? acceptLanguage}) {
    setAcceptLanguage(acceptLanguage);

    final headers = <String, dynamic>{
      Headers.contentTypeHeader: Headers.jsonContentType,
      'Accept-Language': _acceptLanguage,
    };
    if (ApiConstants.shopSecretKey.trim().isNotEmpty) {
      headers['secretKey'] = ApiConstants.shopSecretKey;
    }

    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: headers,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (_authToken != null) {
            options.headers['Authorization'] = 'Bearer $_authToken';
          } else {
            options.headers.remove('Authorization');
          }
          options.headers['Accept-Language'] = _acceptLanguage;
          if (ApiConstants.shopSecretKey.trim().isNotEmpty) {
            options.headers['secretKey'] = ApiConstants.shopSecretKey;
          }
          handler.next(options);
        },
        onError: (exception, handler) {
          final ApiErrorModel errorModel = ApiErrorHandler.handleToModel(
            exception,
          );
          handler.reject(exception.copyWith(error: errorModel));
        },
      ),
    );

    if (kDebugMode && dio.interceptors.whereType<PrettyDioLogger>().isEmpty) {
      dio.interceptors.add(
        PrettyDioLogger(
          request: true,
          requestHeader: false,
          requestBody: true,
          responseBody: true,
          error: true,
        ),
      );
    }

    return dio;
  }
}
