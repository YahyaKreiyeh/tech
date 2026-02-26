import 'package:tech/core/models/api_response_model.dart';
import 'package:tech/features/shops/domain/models/shop_entity.dart';

abstract class ShopsRepository {
  Future<ApiResponseModel<List<ShopEntity>>> getAllShops();
}
