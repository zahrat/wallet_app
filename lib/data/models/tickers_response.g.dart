// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tickers_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TickersResponse _$TickersResponseFromJson(Map<String, dynamic> json) =>
    _TickersResponse(
      id: json['id'] as String,
      quotes: Quotes.fromJson(json['quotes'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TickersResponseToJson(_TickersResponse instance) =>
    <String, dynamic>{'id': instance.id, 'quotes': instance.quotes};
