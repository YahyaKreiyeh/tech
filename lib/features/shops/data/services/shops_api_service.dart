import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:tech/core/networking/api_constants.dart';
import 'package:tech/features/shops/data/models/shops_response_model.dart';

part 'shops_api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ShopsApiService {
  factory ShopsApiService(Dio dio) = _ShopsApiService;

  @GET(ApiConstants.findAllShopsPath)
  Future<ShopsResponseModel> getAllShops(
    @Query('deviceKind') String deviceKind,
  );
}
