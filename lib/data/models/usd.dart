import 'package:freezed_annotation/freezed_annotation.dart';

part 'usd.freezed.dart';
part 'usd.g.dart';

@freezed
abstract class Usd with _$Usd {
  const factory Usd({
    required double price,
    @JsonKey(name: 'percent_change_24h') required double percentChange24h,
  }) = _Usd;

  factory Usd.fromJson(Map<String, dynamic> json) => _$UsdFromJson(json);
}
