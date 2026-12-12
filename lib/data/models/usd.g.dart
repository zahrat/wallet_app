// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usd.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Usd _$UsdFromJson(Map<String, dynamic> json) => _Usd(
  price: (json['price'] as num).toDouble(),
  percentChange24h: (json['percent_change_24h'] as num).toDouble(),
);

Map<String, dynamic> _$UsdToJson(_Usd instance) => <String, dynamic>{
  'price': instance.price,
  'percent_change_24h': instance.percentChange24h,
};
