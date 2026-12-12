import 'package:flutter/material.dart';
import 'package:wallet_app/l10n/app_localizations.dart';
import 'package:wallet_app/ui/core/theme/app_colors_extension.dart';
import 'package:wallet_app/ui/core/ui/index.dart';

class AssetInfo extends StatelessWidget {
  const AssetInfo({
    super.key,
    required this.balance,
    required this.currentPrice,
    required this.percentChange24h,
  });
  final double balance;
  final double currentPrice;
  final double percentChange24h;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<AppColorsExtension>();

    return RoundedCard(
      child: Row(
        children: [
          InfoItem(
            textTheme: textTheme,
            colors: colors,
            value: currentPrice.toStringAsFixed(2),
            label: localizations!.currentPrice,
          ),
          InfoItem(
            textTheme: textTheme,
            colors: colors,
            value: "\$${(balance * currentPrice).toStringAsFixed(2)}",
            label: localizations!.totalValue,
          ),
          InfoItem(
            textTheme: textTheme,
            colors: colors,
            value: percentChange24h.toStringAsFixed(2),
            label: localizations!.percentChange24h,
          ),
        ],
      ),
    );
  }
}

class InfoItem extends StatelessWidget {
  const InfoItem({
    super.key,
    required this.label,
    required this.textTheme,
    required this.colors,
    required this.value,
  });

  final String label;
  final TextTheme textTheme;
  final AppColorsExtension? colors;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          AppText(
            text: label,
            style: textTheme.titleSmall?.copyWith(color: colors!.grayText),
          ),
          AppText(
            text: value,
            style: textTheme.titleMedium,
            textDirection: TextDirection.ltr,
          ),
        ],
      ),
    );
  }
}
