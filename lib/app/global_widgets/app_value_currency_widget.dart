import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../features/settings/providers/settings_service_provider.dart';
import 'app_text_widget.dart';

class AppValueCurrencyWidget extends ConsumerWidget {
  final String value;
  final TextStyle? valueStyle;
  final Color? valueColor;
  final double valueFontSize;
  final FontWeight? valueFontWeight;
  final String currency;
  final TextStyle? currencyStyle;
  final Color? currencyColor;
  final double currencyFontSize;
  final FontWeight? currencyFontWeight;
  final bool isVertical;
  final AlignmentGeometry? alignment;
  final bool withBackground;
  final Color? backgroundColor;
  final double? backgroundHorizontalPadding;
  final double? backgroundVerticalPadding;
  final bool isLineThrough;
  final void Function()? onTap;
  final bool showCurrency;

  const AppValueCurrencyWidget({
    super.key,
    required this.value,
    this.valueStyle,
    this.valueColor,
    this.valueFontSize = AppDimensions.fontSize14,
    this.valueFontWeight,
    this.currency = '',
    this.currencyStyle,
    this.currencyColor,
    this.currencyFontSize = AppDimensions.fontSize14,
    this.currencyFontWeight,
    this.isVertical = false,
    this.alignment,
    this.withBackground = false,
    this.backgroundColor,
    this.backgroundHorizontalPadding,
    this.backgroundVerticalPadding,
    this.isLineThrough = false,
    this.onTap,
    this.showCurrency = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    var currencyToShow = currency;

    if (currencyToShow.isEmpty) {
      final settingsService = ref.read(
        settingsServiceProvider,
      );
      final generalSettings = settingsService.general;

      currencyToShow = generalSettings.unitsInfo.costUnit;
    }

    final content = [
      // Value
      AppTextWidget(
        value,
        fontSize: valueFontSize,
        fontWeight: valueFontWeight,
        textStyle: valueStyle,
        textDirection: value.textDirection,
        textColor: valueColor ?? context.theme.textTheme.headlineSmall!.color,
        maxLines: 1,
        isLineThrough: isLineThrough,
        isAutoSized: true,
      ),

      // Space
      if (currencyToShow.isNotEmpty && showCurrency)
        Gap(
          AppDimensions.marginOrPadding04,
        ),

      // Currency
      if (currencyToShow.isNotEmpty && showCurrency)
        AppTextWidget(
          currencyToShow,
          fontSize: currencyFontSize,
          fontWeight: currencyFontWeight,
          textStyle: currencyStyle,
          textDirection: currencyToShow.textDirection,
          textColor: currencyColor ?? context.theme.textTheme.headlineSmall!.color,
          maxLines: 1,
          isLineThrough: isLineThrough,
          isAutoSized: true,
        ),
    ];

    final contentWithParent = isVertical
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: content,
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: content,
          );

    return !withBackground
        ? contentWithParent
        : AppRippleWidget(
            onTap: onTap,
            child: Ink(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: backgroundHorizontalPadding ?? AppDimensions.marginOrPadding12,
                vertical: backgroundVerticalPadding ?? AppDimensions.marginOrPadding04,
              ),
              decoration: BoxDecoration(
                color: backgroundColor ?? context.theme.colorScheme.primary,
                borderRadius: BorderRadiusDirectional.all(
                  Radius.circular(
                    AppDimensions.radius08,
                  ),
                ),
              ),
              child: contentWithParent,
            ),
          );
  }
}
