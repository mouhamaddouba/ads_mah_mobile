import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_value_currency_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AppCostsWidget extends StatelessWidget {
  final double productsCost;
  final double? productsCostAfterDiscount;
  final double deliveryCost;
  final double? deliveryCostAfterDiscount;
  final double totalCost;
  final double? totalCostAfterDiscount;
  final double? labelFontSize;
  final FontWeight? labelFontWeight;
  final double? valueFontSize;
  final FontWeight? valueFontWight;
  final bool withLabel;

  const AppCostsWidget({
    super.key,
    required this.productsCost,
    required this.productsCostAfterDiscount,
    required this.deliveryCost,
    required this.deliveryCostAfterDiscount,
    required this.totalCost,
    required this.totalCostAfterDiscount,
    this.labelFontSize = AppDimensions.fontSize16,
    this.labelFontWeight = FontWeight.w600,
    this.valueFontSize = AppDimensions.fontSize16,
    this.valueFontWight = FontWeight.w600,
    this.withLabel = true,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final newProductsCost = productsCost.round().toString();
    final newProductsCostAfterDiscount = productsCostAfterDiscount?.round().toString() ?? '';
    final newDeliveryCost = deliveryCost.round().toString();
    final newDeliveryCostAfterDiscount = deliveryCostAfterDiscount?.round().toString() ?? '';
    final newTotalCost = totalCost.round().toString();
    final newTotalCostAfterDiscount = totalCostAfterDiscount?.round().toString() ?? '';

    return Column(
      children: [
        AppLabelValueWidget(
          label: !withLabel ? '' : context.localization.cost,
          labelFontSize: context.theme.textTheme.titleMedium?.fontSize,
          labelFontWeight: context.theme.textTheme.titleMedium?.fontWeight,
          labelTextColor: context.theme.colorScheme.primary,
          valueWidget: Column(
            children: [
              // Space
              Gap(
                AppDimensions.marginOrPadding04,
              ),

              // Products cost
              _getLabelValueWidget(
                context: context,
                label: context.localization.productsCost,
                value: newProductsCost,
                labelFontSize: labelFontSize,
                labelFontWeight: labelFontWeight,
                valueFontSize: valueFontSize,
                valueFontWight: valueFontWight,
              ),

              // Space
              Gap(
                AppDimensions.marginOrPadding04,
              ),

              // Delivery cost
              _getLabelValueWidget(
                context: context,
                label: context.localization.deliveryCost,
                labelFontSize: labelFontSize,
                labelFontWeight: labelFontWeight,
                value: newDeliveryCost,
                valueFontSize: valueFontSize,
                valueFontWight: valueFontWight,
              ),

              // Space
              Gap(
                AppDimensions.marginOrPadding04,
              ),

              // Total cost
              _getLabelValueWidget(
                context: context,
                label: context.localization.totalCost,
                labelFontSize: labelFontSize,
                labelFontWeight: labelFontWeight,
                value: newTotalCost,
                valueFontSize: valueFontSize,
                valueFontWight: valueFontWight,
              ),

              // Products cost after discount
              if (newProductsCostAfterDiscount.isNotEmptyOrZero)
                _getLabelValueWidget(
                  context: context,
                  label: context.localization.productsCostAfterDiscount,
                  labelFontSize: labelFontSize,
                  labelFontWeight: labelFontWeight,
                  value: newProductsCostAfterDiscount,
                  valueFontSize: valueFontSize,
                  valueFontWight: valueFontWight,
                ),

              // Delivery cost after discount
              if (newDeliveryCostAfterDiscount.isNotEmptyOrZero)
                _getLabelValueWidget(
                  context: context,
                  label: context.localization.deliveryCostAfterDiscount,
                  labelFontSize: labelFontSize,
                  labelFontWeight: labelFontWeight,
                  value: newDeliveryCostAfterDiscount,
                  valueFontSize: valueFontSize,
                  valueFontWight: valueFontWight,
                ),

              // Total cost after discount
              if (newTotalCostAfterDiscount.isNotEmptyOrZero)
                _getLabelValueWidget(
                  context: context,
                  label: context.localization.totalCostAfterDiscount,
                  labelFontSize: labelFontSize,
                  labelFontWeight: labelFontWeight,
                  value: newTotalCostAfterDiscount,
                  valueFontSize: valueFontSize,
                  valueFontWight: valueFontWight,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _getLabelValueWidget({
    required BuildContext context,
    required String label,
    required String value,
    required double? labelFontSize,
    required FontWeight? labelFontWeight,
    required double? valueFontSize,
    required FontWeight? valueFontWight,
  }) =>
      AppLabelValueWidget(
        isVertical: false,
        label: label,
        labelFontSize: labelFontSize ?? AppDimensions.fontSize20,
        labelFontWeight: labelFontWeight ?? FontWeight.w900,
        valueWidget: AppValueCurrencyWidget(
          value: value,
          valueFontSize: valueFontSize!,
          valueFontWeight: valueFontWight,
          currencyFontSize: valueFontSize,
          currencyFontWeight: valueFontWight,
        ),
      ).addMargin(
        bottom: AppDimensions.marginOrPadding04,
      );
}
