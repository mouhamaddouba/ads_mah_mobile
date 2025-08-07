import 'package:collection/collection.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../providers/product_variation_index_provider.dart';
import '../../providers/product_variations_controller_provider.dart';
import '../../view_models/product_variations_Item_view_model.dart';
import '../product_variation_widget.dart';

class ProductVariationsListView extends ConsumerWidget {
  final void Function(
    ProductVariationsItemViewModel productVariationsItemViewModel,
  )? onSelect;

  const ProductVariationsListView({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      productVariationsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppDimensions.marginOrPadding16,
        ),
        child: Wrap(
          alignment: WrapAlignment.start,
          runAlignment: WrapAlignment.start,
          spacing: AppDimensions.marginOrPadding10,
          runSpacing: AppDimensions.marginOrPadding10,
          direction: Axis.horizontal,
          verticalDirection: VerticalDirection.down,
          children: viewModels.mapIndexed(
            (
                int index,
                ProductVariationsItemViewModel contentType,
            ) {
              return ProviderScope(
                overrides: [
                  productVariationIndexProvider.overrideWithValue(
                    index,
                  ),
                ],
                child: ProductVariationWidget(
                  onSelect: onSelect,
                ),
              );
            },
          ).toList(),
        ),
      ),
    );
  }
}
