import 'package:dio/dio.dart';
import 'package:wallet_app/config/dio_client.dart';
import 'package:wallet_app/data/models/tickers_response.dart';

class CurrencyService {
  static Future<double> fetchPriceByAssetId(String assetId) async {
    Response response = await dioClient.get("tickers/$assetId");
    try {
      final tickersResponse = TickersResponse.fromJson(response.data);
      return tickersResponse.quotes.usd.price;
    } catch (e) {
      return 0;
    }
  }

  static Future<TickersResponse?> fetchAssetByAssetId(String assetId) async {
    Response response = await dioClient.get("tickers/$assetId");
    try {
      final tickersResponse = TickersResponse.fromJson(response.data);
      return tickersResponse;
    } catch (e) {
      return null;
    }
  }
}
