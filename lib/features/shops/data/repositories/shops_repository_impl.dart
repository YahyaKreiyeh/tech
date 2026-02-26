import 'package:tech/core/models/api_response_model.dart';
import 'package:tech/core/networking/api_constants.dart';
import 'package:tech/core/repositories/base_repository.dart';
import 'package:tech/features/shops/data/mappers/shop_mapper.dart';
import 'package:tech/features/shops/data/services/shops_api_service.dart';
import 'package:tech/features/shops/domain/models/shop_entity.dart';
import 'package:tech/features/shops/domain/repositories/shops_repository.dart';

class ShopsRepositoryImpl extends BaseRepository implements ShopsRepository {
  final ShopsApiService _shopsApiService;

  ShopsRepositoryImpl(this._shopsApiService);

  @override
  Future<ApiResponseModel<List<ShopEntity>>> getAllShops() {
    return executeApiCall(
      apiCall: () => _shopsApiService.getAllShops(ApiConstants.shopDeviceKind),
      mapper: (response) =>
          response.result.map((shop) => shop.toDomain()).toList(),
    );
  }
}
