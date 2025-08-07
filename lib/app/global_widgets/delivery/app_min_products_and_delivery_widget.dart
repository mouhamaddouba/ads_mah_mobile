import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_value_currency_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppMinProductsAndDeliveryWidget extends ConsumerWidget {
  final double productsCost;
  final double? minimumForProducts;

  const AppMinProductsAndDeliveryWidget({
    super.key,
    this.productsCost = 0.0,
    required this.minimumForProducts,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    if (minimumForProducts == null || minimumForProducts == 0.0) {
      return SizedBox.shrink();
    }

    final Color color;
    if (productsCost >= minimumForProducts!) {
      color = AppColors.green08;
    } else {
      color = AppColors.red01;
    }

    return AppContainerWidget(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding10,
      ),
      color: color.applyOpacity(
        value: AppConstants.opacity_01,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Label
          AppTextWidget(
            context.localization.minimumProducts,
            fontWeight: FontWeight.w900,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Minimum
          AppValueCurrencyWidget(
            value: minimumForProducts.toString(),
            valueFontSize: AppDimensions.fontSize20,
            valueFontWeight: FontWeight.w900,
            currencyFontWeight: FontWeight.w900,
            currencyFontSize: AppDimensions.fontSize20,
          ),
        ],
      ),
    );
  }
}
