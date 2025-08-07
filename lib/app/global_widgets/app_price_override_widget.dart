import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_value_currency_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../features/settings/providers/settings_service_provider.dart';

class AppPriceOverrideWidget extends ConsumerWidget {
  final double? basePrice;
  final Color? basePriceColor;
  final double? basePriceFontSize;
  final FontWeight? basePriceFontWeight;
  final bool onlyBasePrice;
  final double? priceOverride;
  final Color? priceOverrideColor;
  final double? priceOverrideFontSize;
  final FontWeight? priceOverrideFontWeight;
  final CrossAxisAlignment columnCrossAxisAlignment;
  final bool isRow;

  const AppPriceOverrideWidget({
    super.key,
    required this.basePrice,
    this.basePriceColor,
    this.basePriceFontSize,
    this.basePriceFontWeight,
    this.onlyBasePrice = true,
    required this.priceOverride,
    this.priceOverrideColor,
    this.priceOverrideFontSize,
    this.priceOverrideFontWeight,
    this.columnCrossAxisAlignment = CrossAxisAlignment.end,
    this.isRow = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isBasePriceEmpty = basePrice == 0.0;
    final isPriceOverrideEmpty = priceOverride == 0.0;

    if (isBasePriceEmpty && isPriceOverrideEmpty) {
      return const SizedBox.shrink();
    }

    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final generalSettings = settingsService.general;

    final costUnit = generalSettings.unitsInfo.costUnit;

    final List<Widget> content = [
      // Price override
      if (!isPriceOverrideEmpty && !onlyBasePrice)
        AppValueCurrencyWidget(
          value: priceOverride.toString(),
          valueColor: priceOverrideColor ?? context.theme.colorScheme.primary,
          valueFontSize: priceOverrideFontSize ?? context.theme.textTheme.titleMedium!.fontSize!,
          valueFontWeight: priceOverrideFontWeight ?? context.theme.textTheme.bodyMedium!.fontWeight!,
          currency: isPriceOverrideEmpty ? '' : costUnit,
          currencyColor: priceOverrideColor ?? context.theme.colorScheme.primary,
          currencyFontSize: priceOverrideFontSize ?? context.theme.textTheme.titleMedium!.fontSize!,
          currencyFontWeight: priceOverrideFontWeight ?? context.theme.textTheme.bodyMedium!.fontWeight!,
        ),

      if (!isPriceOverrideEmpty && isRow && !onlyBasePrice)
        Gap(
          AppDimensions.marginOrPadding10,
        ),

      // Base price
      AppValueCurrencyWidget(
        value: basePrice.toString(),
        valueColor: basePriceColor ??
            (isPriceOverrideEmpty || onlyBasePrice ? context.theme.colorScheme.primary : context.theme.textTheme.titleMedium!.color),
        valueFontSize: !isPriceOverrideEmpty || !onlyBasePrice
            ? basePriceFontSize ?? context.theme.textTheme.bodyLarge!.fontSize!
            : basePriceFontSize ?? context.theme.textTheme.titleMedium!.fontSize!,
        valueFontWeight: basePriceFontWeight ?? context.theme.textTheme.bodyMedium!.fontWeight!,
        currency: costUnit,
        currencyColor: basePriceColor ??
            (isPriceOverrideEmpty || onlyBasePrice ? context.theme.colorScheme.primary : context.theme.textTheme.titleMedium!.color),
        currencyFontSize: !isPriceOverrideEmpty || !onlyBasePrice
            ? basePriceFontSize ?? context.theme.textTheme.bodyLarge!.fontSize!
            : basePriceFontSize ?? context.theme.textTheme.titleMedium!.fontSize!,
        currencyFontWeight: basePriceFontWeight ?? context.theme.textTheme.bodyMedium!.fontWeight!,
        isLineThrough: !isPriceOverrideEmpty && !onlyBasePrice,
      ),
    ];

    return isRow
        ? Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: content,
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: columnCrossAxisAlignment,
            children: content,
          );
  }
}
