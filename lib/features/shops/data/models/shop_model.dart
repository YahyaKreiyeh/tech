import 'package:json_annotation/json_annotation.dart';

part 'shop_model.g.dart';

@JsonSerializable()
class ShopModel {
  @JsonKey(name: '_id')
  final String? id;
  final LocalizedTextModel? shopName;
  final LocalizedTextModel? description;
  final MinimumOrderModel? minimumOrder;
  final AddressModel? address;
  final String? estimatedDeliveryTime;
  final String? coverPhoto;
  final bool? availability;

  const ShopModel({
    this.id,
    this.shopName,
    this.description,
    this.minimumOrder,
    this.address,
    this.estimatedDeliveryTime,
    this.coverPhoto,
    this.availability,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShopModelToJson(this);
}

@JsonSerializable()
class LocalizedTextModel {
  final String? en;
  final String? ar;

  const LocalizedTextModel({this.en, this.ar});

  factory LocalizedTextModel.fromJson(Map<String, dynamic> json) =>
      _$LocalizedTextModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocalizedTextModelToJson(this);
}

@JsonSerializable()
class MinimumOrderModel {
  final num? amount;
  final String? currency;

  const MinimumOrderModel({this.amount, this.currency});

  factory MinimumOrderModel.fromJson(Map<String, dynamic> json) =>
      _$MinimumOrderModelFromJson(json);

  Map<String, dynamic> toJson() => _$MinimumOrderModelToJson(this);
}

@JsonSerializable()
class AddressModel {
  final String? city;
  final String? country;
  final String? otherDetails;
  final String? state;
  final String? street;

  const AddressModel({
    this.city,
    this.country,
    this.otherDetails,
    this.state,
    this.street,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
}
