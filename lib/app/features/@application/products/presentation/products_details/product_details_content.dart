import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/product_details_controller_provider.dart';
import 'widgets/views/product_details_app_bar_view.dart';
import 'widgets/views/product_details_brief_view.dart';
import 'widgets/views/product_details_description_view.dart';
import 'widgets/views/product_details_fields_list_view.dart';
import 'widgets/views/product_details_name_and_price_and_store_view.dart';
import 'widgets/views/product_details_seo_metadata_view.dart';
import 'widgets/views/product_details_tags_view.dart';

class ProductDetailsContent extends HookConsumerWidget {
  const ProductDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isGetLoading = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.isGetLoading,
      ),
    );

    final scrollController = useScrollController();

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          productDetailsControllerProvider.notifier,
        );
        controller.refresh(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
          },
        );
      },
      child: AppSkeletonizerWidget(
        isLoading: isGetLoading,
        child: Column(
          children: [
            // Content
            Expanded(
              child: CustomScrollView(
                controller: scrollController,
                slivers: [
                  // AppBar
                  ProductDetailsAppBarView(
                    scrollController: scrollController,
                  ),

                  // Info
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Info
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Name and price
                            ProductDetailsNameAndPriceAndStoreView(),

                            // Price

                            // info

                            // Details

                            // Attributes

                            // Brief
                            ProductDetailsBriefView(),

                            // Description
                            ProductDetailsDescriptionView(),

                            // Address

                            // ContactInfo

                            // Tags
                            ProductDetailsTagsView(),

                            // Fields
                            ProductDetailsFieldsListView(),
                          ],
                        ).addMargin(
                          start: AppDimensions.marginOrPadding16,
                          end: AppDimensions.marginOrPadding16,
                        ),

                        // Space
                        Gap(
                          AppDimensions.marginOrPadding320,
                        ),
                      ],
                    ),
                  ),

                  // Space
                  // SliverFillRemaining(),
                ],
              ),
            ),

            // Add to cart
          ],
        ),
      ),
    );
  }
}
