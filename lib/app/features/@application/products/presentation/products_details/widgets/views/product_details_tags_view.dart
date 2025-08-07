import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsTagsView extends ConsumerWidget {
  const ProductDetailsTagsView({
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
    final tags = product.tags ?? [];

    if (tags.isEmpty) {
      return SizedBox.shrink();
    }

    return AppLabelValueWidget(
      label: context.localization.tags,
      valueWidget: Wrap(
        spacing: AppDimensions.marginOrPadding10,
        runSpacing: AppDimensions.marginOrPadding10,
        direction: Axis.horizontal,
        children: [
          for (var index = 0; index < tags.length; ++index)
            AppTextWidget(
              tags[index].trim(),
              // isChip: true,
              // withBackground: true,
              // backgroundColor: context.theme.colorScheme.primary.applyOpacity(
              //   value: AppConstants.opacity_01,
              // ),
              children: [
                // Separator
                if (index != tags.length - 1)
                  AppTextWidget(
                    ',',
                  ),
              ],
            ),
        ],
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding10,
    );
  }
}
