import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'product_variations_content.dart';
import 'providers/product_variations_controller_provider.dart';
import 'view_models/product_variations_Item_view_model.dart';

class ProductVariationsView extends ConsumerStatefulWidget {
  final bool withAddToCart;
  final String productId;
  final String? storeId;
  final List<ProductVariationsItemViewModel> viewModels;
  final void Function(
    ProductVariationsItemViewModel productVariationsItemViewModel,
  )? onSelect;

  const ProductVariationsView({
    super.key,
    required this.withAddToCart,
    required this.productId,
    required this.storeId,
    required this.viewModels,
    required this.onSelect,
  });

  @override
  ConsumerState<ProductVariationsView> createState() => _ProductVariationsPageState();
}

class _ProductVariationsPageState extends ConsumerState<ProductVariationsView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          productVariationsControllerProvider.notifier,
        );
        controller.afterViewReady(
          productId: widget.productId,
          storeId: widget.storeId,
          viewModels: widget.viewModels,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return ProductVariationsContent(
      onSelect: widget.onSelect,
    );
  }
}
