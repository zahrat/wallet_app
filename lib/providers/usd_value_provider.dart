import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallet_app/data/models/currency.dart';
import 'package:wallet_app/data/repositories/currency_repository.dart';
import 'package:wallet_app/providers/wallet_provider.dart';

typedef UsdValueParams = ({Currency currency, double amount});

final usdValueProvider = FutureProvider.autoDispose
    .family<double, UsdValueParams>((ref, params) async {
      final wallet = await ref.watch(walletProvider.future);

      final asset = wallet.assets.firstWhere(
        (asset) => asset.currency == params.currency,
        orElse: () => throw Exception('Asset not found'),
      );

      final ticker = await ref.watch(
        currencyRepositoryProvider(asset.id).future,
      );

      return params.amount * ticker.quotes.usd.price;
    });
