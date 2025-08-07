import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsSkuView extends ConsumerWidget {
  const ProductDetailsSkuView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final product = ref
        .read(
          productDetailsControllerProvider,
        )
        .product;

    return AppLabelValueWidget(
      label: context.localization.sku,
      isVertical: false,
      valueWidget: AppTextWidget(
        product.sku,
      ),
    );
  }
}
