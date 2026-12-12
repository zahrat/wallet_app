import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wallet_app/data/models/asset.dart';
import 'package:wallet_app/data/repositories/currency_repository.dart';
import 'package:wallet_app/l10n/app_localizations.dart';
import 'package:wallet_app/ui/asset_detail/widgets/asset_detail_header.dart';
import 'package:wallet_app/ui/asset_detail/widgets/asset_info.dart';
import 'package:wallet_app/ui/core/theme/index.dart';
import 'package:wallet_app/ui/core/ui/index.dart';
import 'package:wallet_app/ui/transactions/view_models/transaction_view_model.dart';

class AssetDetailScreen extends ConsumerWidget {
  const AssetDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Asset asset = GoRouterState.of(context).extra! as Asset;
    final localizations = AppLocalizations.of(context)!;
    final tickerProvider = currencyRepositoryProvider(asset.id);

    ref.listen(transactionViewModelProvider, (previous, next) {
      showProviderError(context, ref, previous, next, null);
    });

    ref.listen(tickerProvider, (previous, next) {
      showProviderError(
        context,
        ref,
        previous,
        next,
        () => ref.invalidate(tickerProvider),
      );
    });

    final ticker = ref.watch(tickerProvider);
    final wallet = ref.watch(transactionViewModelProvider);
    final viewModel = ref.read(transactionViewModelProvider.notifier);
    final getAssetBalance = viewModel.getAssetBalance;
    final transactions = viewModel.getTransactions(currency: asset.currency);

    return AppContainer(
      pageTitle: localizations.assetDetail,
      body: SingleChildScrollView(
        child: Column(
          spacing: Spacing.xl,
          children: [
            AsyncValueView(
              showError: false,
              value: ticker,
              data: (tickerData) {
                return Column(
                  spacing: Spacing.xl,
                  children: [
                    AssetDetailHeader(
                      icon: asset.icon,
                      symbol: tickerData?.symbol ?? '',
                      name: tickerData?.name ?? '',
                      balance: asset.balance,
                      currency: asset.currency.name,
                      priceInUsd: tickerData?.quotes.usd.price ?? 0,
                    ),
                    AssetInfo(
                      balance: asset.balance,
                      currentPrice: tickerData?.quotes.usd.price ?? 0,
                      percentChange24h:
                          tickerData?.quotes.usd.percentChange24h ?? 0,
                    ),
                  ],
                );
              },
            ),
            AsyncValueView(
              value: wallet,
              data: (loadedWallet) => TransactionList(
                transactions: transactions,
                walletAddress: loadedWallet.address,
                getAssetBalance: getAssetBalance,
                label: localizations.transactions,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
