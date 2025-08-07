import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_price_override_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsPriceView extends ConsumerWidget {
  const ProductDetailsPriceView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final productViewModel = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.productViewModel,
      ),
    );

    final basePrice = productViewModel.basePrice;
    final priceOverride = productViewModel.priceOverride;

    final isBasePriceEmpty = basePrice == 0.0;
    final isPriceOverrideEmpty = priceOverride == 0.0;

    if (isBasePriceEmpty && isPriceOverrideEmpty) {
      return const SizedBox.shrink();
    }
    return AppPriceOverrideWidget(
      basePrice: basePrice,
      basePriceFontSize: context.theme.textTheme.titleLarge?.fontSize,
      basePriceFontWeight: FontWeight.w700,
      priceOverride: priceOverride,
      priceOverrideFontSize: context.theme.textTheme.titleLarge?.fontSize,
      priceOverrideFontWeight: FontWeight.w700,
    );
  }
}
