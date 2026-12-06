import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wallet_app/data/models/usd.dart';

part 'quotes.freezed.dart';
part 'quotes.g.dart';

@freezed
abstract class Quotes with _$Quotes {
  const factory Quotes({@JsonKey(name: 'USD') required Usd usd}) = _Quotes;

  factory Quotes.fromJson(Map<String, dynamic> json) => _$QuotesFromJson(json);
}
