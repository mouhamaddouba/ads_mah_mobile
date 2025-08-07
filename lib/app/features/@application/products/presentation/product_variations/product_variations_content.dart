import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/product_variations_controller_provider.dart';
import 'view_models/product_variations_Item_view_model.dart';
import 'widget/view/product_variations_list_view.dart';

class ProductVariationsContent extends ConsumerWidget {
  final void Function(
    ProductVariationsItemViewModel productVariationsItemViewModel,
  )? onSelect;

  const ProductVariationsContent({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      productVariationsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const SizedBox.shrink();
    }

    final viewModels = ref
        .read(
          productVariationsControllerProvider,
        )
        .viewModels;

    if (viewModels.isEmpty) {
      return const SizedBox.shrink();
    }

    return AppLabelValueWidget(
      // labelPadding: EdgeInsetsDirectional.only(
      //   start: AppDimensions.marginOrPadding16,
      //   end: AppDimensions.marginOrPadding16,
      // ),
      // label: context.localization.value,
      labelTextColor: context.theme.colorScheme.primary,
      labelFontSize: context.theme.textTheme.titleLarge?.fontSize,
      labelFontWeight: context.theme.textTheme.titleLarge?.fontWeight,
      valueWidget: ProductVariationsListView(
        onSelect: onSelect,
      ),
    );
  }
}
