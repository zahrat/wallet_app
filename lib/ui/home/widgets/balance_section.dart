import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallet_app/data/repositories/currency_repository.dart';
import 'package:wallet_app/extensions/number_extension.dart';
import 'package:wallet_app/l10n/app_localizations.dart';
import 'package:wallet_app/providers/total_balance_provider.dart';
import 'package:wallet_app/ui/core/ui/index.dart';

class BalanceSection extends ConsumerWidget {
  const BalanceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final localizations = AppLocalizations.of(context);
    final AsyncValue<double> balanceAsync = ref.watch(totalBalanceProvider);
    double previousValue = 0;

    ref.listen(totalBalanceProvider, (previous, next) {
      previousValue = previous?.value ?? 0;
      showProviderError(
        context,
        ref,
        previous,
        next,
        () => ref.invalidate(currencyRepositoryProvider),
      );
    });

    return RoundedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: localizations!.totalBalace,
            style: textTheme.titleMedium,
          ),
          AsyncValueView<double>(
            value: balanceAsync,
            onRetry: () => ref.invalidate(currencyRepositoryProvider),
            showError: false,
            previousValue: previousValue,
            data: (balance) => AppText(
              text: '\$${balance.separateByComma()}',
              style: textTheme.titleLarge,
            ),
          ),
        ],
      ),
    );
  }
}
