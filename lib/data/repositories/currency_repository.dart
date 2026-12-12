import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallet_app/data/models/tickers_response.dart';
import 'package:wallet_app/data/services/currency_service.dart';

final currencyRepositoryProvider =
    FutureProvider.family<TickersResponse?, String>((ref, assetId) async {
      final tickersResponse = await CurrencyService.fetchAssetByAssetId(
        assetId,
      );

      final timer = Timer(
        const Duration(seconds: 5),
        () => ref.invalidateSelf(),
      );
      ref.onDispose(() => timer.cancel());
      if (tickersResponse == null) {
        print("***");
      }
      print("$tickersResponse -----");

      return tickersResponse;
    });
