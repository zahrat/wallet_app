import 'package:freezed_annotation/freezed_annotation.dart';

part 'usd.freezed.dart';
part 'usd.g.dart';

@freezed
abstract class Usd with _$Usd {
  const factory Usd({required double price}) = _Usd;

  factory Usd.fromJson(Map<String, dynamic> json) => _$UsdFromJson(json);
}
