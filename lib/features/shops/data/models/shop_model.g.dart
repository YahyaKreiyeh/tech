// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopModel _$ShopModelFromJson(Map<String, dynamic> json) => ShopModel(
  id: json['_id'] as String?,
  shopName: json['shopName'] == null
      ? null
      : LocalizedTextModel.fromJson(json['shopName'] as Map<String, dynamic>),
  description: json['description'] == null
      ? null
      : LocalizedTextModel.fromJson(
          json['description'] as Map<String, dynamic>,
        ),
  minimumOrder: json['minimumOrder'] == null
      ? null
      : MinimumOrderModel.fromJson(
          json['minimumOrder'] as Map<String, dynamic>,
        ),
  address: json['address'] == null
      ? null
      : AddressModel.fromJson(json['address'] as Map<String, dynamic>),
  estimatedDeliveryTime: json['estimatedDeliveryTime'] as String?,
  coverPhoto: json['coverPhoto'] as String?,
  availability: json['availability'] as bool?,
);

Map<String, dynamic> _$ShopModelToJson(ShopModel instance) => <String, dynamic>{
  '_id': instance.id,
  'shopName': instance.shopName,
  'description': instance.description,
  'minimumOrder': instance.minimumOrder,
  'address': instance.address,
  'estimatedDeliveryTime': instance.estimatedDeliveryTime,
  'coverPhoto': instance.coverPhoto,
  'availability': instance.availability,
};

LocalizedTextModel _$LocalizedTextModelFromJson(Map<String, dynamic> json) =>
    LocalizedTextModel(en: json['en'] as String?, ar: json['ar'] as String?);

Map<String, dynamic> _$LocalizedTextModelToJson(LocalizedTextModel instance) =>
    <String, dynamic>{'en': instance.en, 'ar': instance.ar};

MinimumOrderModel _$MinimumOrderModelFromJson(Map<String, dynamic> json) =>
    MinimumOrderModel(
      amount: json['amount'] as num?,
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$MinimumOrderModelToJson(MinimumOrderModel instance) =>
    <String, dynamic>{'amount': instance.amount, 'currency': instance.currency};

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) => AddressModel(
  city: json['city'] as String?,
  country: json['country'] as String?,
  otherDetails: json['otherDetails'] as String?,
  state: json['state'] as String?,
  street: json['street'] as String?,
);

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
    <String, dynamic>{
      'city': instance.city,
      'country': instance.country,
      'otherDetails': instance.otherDetails,
      'state': instance.state,
      'street': instance.street,
    };
