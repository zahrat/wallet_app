// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Asset _$AssetFromJson(Map<String, dynamic> json) => _Asset(
  currency: $enumDecode(_$CurrencyEnumMap, json['currency']),
  balance: (json['balance'] as num).toDouble(),
  label: json['label'] as String,
  icon: json['icon'] as String,
  id: json['id'] as String,
);

Map<String, dynamic> _$AssetToJson(_Asset instance) => <String, dynamic>{
  'currency': _$CurrencyEnumMap[instance.currency]!,
  'balance': instance.balance,
  'label': instance.label,
  'icon': instance.icon,
  'id': instance.id,
};

const _$CurrencyEnumMap = {
  Currency.eth: 'eth',
  Currency.btc: 'btc',
  Currency.usdt: 'usdt',
};
