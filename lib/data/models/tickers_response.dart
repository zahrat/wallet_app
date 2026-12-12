import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wallet_app/data/models/quotes.dart';

part 'tickers_response.freezed.dart';
part 'tickers_response.g.dart';

@freezed
abstract class TickersResponse with _$TickersResponse {
  const factory TickersResponse({
    required String id,
    required Quotes quotes,
    required String name,
    required String symbol,
  }) = _TickersResponse;

  factory TickersResponse.fromJson(Map<String, dynamic> json) =>
      _$TickersResponseFromJson(json);
}
