import 'package:json_annotation/json_annotation.dart';
import 'package:tech/features/shops/data/models/shop_model.dart';

part 'shops_response_model.g.dart';

@JsonSerializable()
class ShopsResponseModel {
  final List<ShopModel> result;

  const ShopsResponseModel({this.result = const []});

  factory ShopsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ShopsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShopsResponseModelToJson(this);
}
