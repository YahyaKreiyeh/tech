import 'package:tech/core/models/api_response_model.dart';
import 'package:tech/features/shops/domain/models/shop_entity.dart';
import 'package:tech/features/shops/domain/repositories/shops_repository.dart';

class GetShopsUseCase {
  final ShopsRepository _shopsRepository;

  const GetShopsUseCase(this._shopsRepository);

  Future<ApiResponseModel<List<ShopEntity>>> call() {
    return _shopsRepository.getAllShops();
  }
}
