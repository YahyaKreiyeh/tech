import 'package:dio/dio.dart';
import 'package:tech/core/models/api_response_model.dart';
import 'package:tech/core/networking/api_error_handler.dart';
import 'package:tech/core/networking/api_error_model.dart';

abstract class BaseRepository {
  Future<ApiResponseModel<T>> executeApiCall<T, R>({
    required Future<R> Function() apiCall,
    required T Function(R response) mapper,
    void Function(T data)? onSuccess,
    void Function(ApiErrorModel error)? onError,
    void Function()? onComplete,
  }) async {
    try {
      final response = await apiCall();
      final data = mapper(response);
      onSuccess?.call(data);
      return ApiResponseModel.success(data);
    } on DioException catch (e) {
      final errorModel = ApiErrorHandler.handleToModel(e);
      onError?.call(errorModel);
      return ApiResponseModel.failure(errorModel);
    } catch (_) {
      const fallbackError = ApiErrorModel(
        status: 500,
        title: 'Unexpected Error',
        description: 'Something went wrong. Please try again.',
      );
      onError?.call(fallbackError);
      return const ApiResponseModel.failure(fallbackError);
    } finally {
      onComplete?.call();
    }
  }
}
