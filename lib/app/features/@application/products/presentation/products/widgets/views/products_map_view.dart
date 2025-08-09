import 'package:ads_mah_mobile/app/global_widgets/map/app_map_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/products_controller_provider.dart';
import 'products_list_view_horizontal_view.dart';

class ProductsMapView extends ConsumerWidget {
  const ProductsMapView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      productsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    // final longitude = viewModels.first.data.longitude ??0.0;
    // final latitude =viewModels.first.data.latitude ?? 0.0;

    return Stack(
      children: [
        // Map
        Positioned.fill(
          child: AppMapWidget(
            locationLongitude: 0.0,
            locationLatitude: 0.0,
            withEdit: false,
            zoomControlsEnabled: false,
          ),
        ),

        // ListView
        DraggableScrollableSheet(
          initialChildSize: 0.25,
          minChildSize: 0.25,
          maxChildSize: 0.9,
          builder: (
            context,
            scrollController,
          ) {
            return CustomScrollView(
              controller: scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: SizedBox(
                    child: ProductsListViewHorizontalView(),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
