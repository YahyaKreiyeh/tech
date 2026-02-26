// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shops_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopsResponseModel _$ShopsResponseModelFromJson(Map<String, dynamic> json) =>
    ShopsResponseModel(
      result:
          (json['result'] as List<dynamic>?)
              ?.map((e) => ShopModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ShopsResponseModelToJson(ShopsResponseModel instance) =>
    <String, dynamic>{'result': instance.result};
