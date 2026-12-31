import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wallet_app/data/models/asset.dart';
import 'package:wallet_app/extensions/number_extension.dart';
import 'package:wallet_app/l10n/app_localizations.dart';
import 'package:wallet_app/providers/usd_value_provider.dart';
import 'package:wallet_app/ui/core/theme/index.dart';
import 'package:wallet_app/ui/core/ui/list_empty_state.dart';
import 'package:wallet_app/ui/core/ui/photo_hero.dart';
import 'package:wallet_app/ui/home/widgets/section_label.dart';

import '../../core/ui/index.dart';

class YourAssets extends StatelessWidget {
  const YourAssets({super.key, required this.assets});
  final List<Asset> assets;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    void onTap(Asset asset) {
      context.push('home/assetDetail', extra: asset);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Spacing.md,
      children: [
        SectionLabel(label: localizations!.yourAssets),
        RoundedCard(
          child: assets.isEmpty
              ? Center(child: ListEmptyState())
              : ListView.builder(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final asset = assets[index];
                    return Consumer(
                      key: ValueKey(asset.id),
                      builder: (context, ref, child) {
                        final usdValue = ref.watch(
                          usdValueProvider((
                            currency: asset.currency,
                            amount: asset.balance,
                          )),
                        );
                        return CurrencyItem(
                          asset: asset,
                          onTapAsset: () => onTap(asset),
                          balance: usdValue.value,
                          loadingBalance:
                              usdValue.isLoading && !usdValue.hasValue,
                        );
                      },
                    );
                  },
                  itemCount: assets.length,
                ),
        ),
      ],
    );
  }
}

class CurrencyItem extends StatelessWidget {
  const CurrencyItem({
    super.key,
    required this.asset,
    this.balance,
    this.onTapAsset,
    this.loadingBalance = true,
  });
  final Asset asset;
  final double? balance;
  final void Function()? onTapAsset;
  final bool loadingBalance;

  @override
  Widget build(BuildContext context) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    final listItemStyles = Theme.of(context).extension<ListItemTextStyles>();

    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 4, 0, 4),
      child: InkWell(
        onTap: onTapAsset,
        child: Row(
          spacing: Spacing.sm,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Row(
              spacing: Spacing.sm,
              children: [
                CircleAvatar(
                  backgroundColor: secondaryColor,
                  child: PhotoHero(
                    photo: asset.icon,
                    width: 50,
                    onTap: onTapAsset,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: asset.currency.name.toUpperCase(),
                      style: listItemStyles!.listItemTitle,
                    ),
                    AppText(
                      text:
                          "${asset.balance} ${asset.currency.name.toUpperCase()}",
                      style: listItemStyles.listItemDescription,
                    ),
                  ],
                ),
              ],
            ),

            Row(
              crossAxisAlignment: CrossAxisAlignment.end,

              children: [
                loadingBalance
                    ? const LoadIndicator()
                    : AppText(
                        text: balance != null
                            ? "\$${double.parse(balance!.toStringAsFixed(2)).separateByComma()}"
                            : "-",
                        style: listItemStyles.listItemTitle,
                      ),
                const Icon(Icons.keyboard_arrow_right_outlined),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
