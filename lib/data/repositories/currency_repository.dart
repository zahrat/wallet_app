import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallet_app/data/services/currency_service.dart';

final currencyRepositoryProvider = FutureProvider.family<double, String>((
  ref,
  assetId,
) async {
  final price = await CurrencyService.fetchPriceByAssetId(assetId);

  final timer = Timer(const Duration(seconds: 5), () => ref.invalidateSelf());
  ref.onDispose(() => timer.cancel());
  return price;
});
