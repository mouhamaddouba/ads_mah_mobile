import 'package:ads_mah_mobile/app/global_widgets/map/app_map_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../products/providers/products_controller_provider.dart';
import 'package:flutter/material.dart';
import 'widgets/views/products_list_view_horizontal_view.dart';
import 'widgets/views/products_list_view.dart';
import 'widgets/views/products_map_view.dart';

class ProductsContent extends ConsumerWidget {
  const ProductsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isShowMap = ref.watch(
      productsControllerProvider.select(
        (value) => value.isShowMap,
      ),
    );

    if (!isShowMap) return ProductsListView();

    return ProductsMapView();
  }
}
