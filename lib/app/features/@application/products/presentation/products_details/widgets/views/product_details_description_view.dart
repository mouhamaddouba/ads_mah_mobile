import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_html_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsDescriptionView extends ConsumerWidget {
  const ProductDetailsDescriptionView({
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
    final description = product.description ?? '';

    if (description.isEmpty) {
      return SizedBox.shrink();
    }

    return AppLabelValueWidget(
      label: context.localization.description,
      valueWidget: AppHtmlWidget(
        html: description,
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding10,
    );
  }
}
