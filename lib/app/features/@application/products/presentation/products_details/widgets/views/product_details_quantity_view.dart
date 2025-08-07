import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_quantity_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsQuantityView extends ConsumerWidget {
  const ProductDetailsQuantityView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final quantity = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.quantity,
      ),
    );

    final productBundleId = ref
        .read(
          productDetailsControllerProvider,
        )
        .productBundleId;

    final productViewModel = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.productViewModel,
      ),
    );

    final stockQuantity = productViewModel.stockQuantity ?? 0.0;

    return AppQuantityWidget(
      quantity: productBundleId == null ? quantity : 0.0,
      availableQuantity: stockQuantity.toDouble(),
      buttonSize: AppDimensions.height36,
      onChange: (
        double quantity,
      ) {
        final controller = ref.read(
          productDetailsControllerProvider.notifier,
        );
        controller.updateQuantity(
          value: quantity,
        );
      },
    );
  }
}
