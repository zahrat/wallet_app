import 'package:flutter/material.dart';
import 'package:wallet_app/ui/core/theme/index.dart';
import 'package:wallet_app/ui/core/ui/index.dart';
import 'package:wallet_app/ui/core/ui/photo_hero.dart';

class AssetDetailHeader extends StatelessWidget {
  const AssetDetailHeader({
    super.key,
    required this.icon,
    required this.name,
    required this.symbol,
    required this.balance,
    required this.currency,
    required this.priceInUsd,
  });

  final String icon;
  final String name;
  final String symbol;
  final double balance;
  final String currency;
  final double priceInUsd;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Spacing.md,
      children: [
        Row(
          spacing: Spacing.md,
          children: [
            PhotoHero(photo: icon, width: 100),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(text: name, style: textTheme.titleLarge),
                AppText(
                  text: '$balance ${currency.toUpperCase()}',
                  style: textTheme.titleMedium,
                  textDirection: TextDirection.ltr,
                ),
                AppText(
                  text: "1 $symbol ~ \$${priceInUsd.toStringAsFixed(2)}",
                  style: textTheme.titleMedium,
                  textDirection: TextDirection.ltr,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
