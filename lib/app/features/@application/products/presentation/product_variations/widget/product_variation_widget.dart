import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/favorites/core/constants/enums/favorite_types_enum.dart';
import 'package:ads_mah_mobile/app/features/@application/reviews/core/constants/enums/reviews_type_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_favorite_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_price_override_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/reviews/app_to_reviews_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/product_variation_index_provider.dart';
import '../providers/product_variations_controller_provider.dart';
import '../view_models/product_variations_Item_view_model.dart';

class ProductVariationWidget extends ConsumerWidget {
  final void Function(
    ProductVariationsItemViewModel productVariationsItemViewModel,
  )? onSelect;

  const ProductVariationWidget({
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

    final index = ref.watch(
      productVariationIndexProvider,
    );

    final viewModel = viewModels[index];
    final sku = viewModel.sku ?? '';
    final price = viewModel.price;
    final priceOverride = viewModel.priceOverride;

    final imagePath = viewModel.imagesUrls?.firstOrNull;
    final imageIsNull = viewModel.imagesUrls == null;

    return AppContainerWidget(
      // width: AppDimensions.width245,
      onTap: viewModel.isSelected
          ? null
          : () {
              final controller = ref.read(
                productVariationsControllerProvider.notifier,
              );
              controller.select(
                index: index,
                viewModel: viewModel,
              );

              onSelect?.call(
                viewModel,
              );
            },
      border: viewModel.isSelected
          ? Border.all(
              color: context.theme.colorScheme.primary,
            )
          : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Image
          if (!imageIsNull)
            AppImageWidget(
              path: imagePath,
              height: AppDimensions.height60,
              width: AppDimensions.width60,
              isRounded: true,
              radius: AppDimensions.radius05,
              disablePreview: true,
              fit: BoxFit.cover,
            ).addMargin(
              end: AppDimensions.marginOrPadding10,
            ),

          // Info
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Favorite and SKU
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // // Favorite
                  // AppFavoriteIconWidget(
                  //   itemType: FavoriteTypesEnum.productVariation.key,
                  //   itemId: viewModel.id,
                  //   isSelected: viewModel.isFavorite,
                  //   withBackground: false,
                  //   size: AppDimensions.iconSize20,
                  // ).addMargin(
                  //   end: AppDimensions.marginOrPadding04,
                  // ),

                  // SKU
                  AppTextWidget(
                    sku,
                    isAutoSized: true,
                  ),
                ],
              ),

              AppToReviewsWidget(
                reviewInfo: viewModel.reviewInfo,
                title: sku,
                type: ReviewsTypeEnum.productVariation.key,
                orderId: null,
                storeId: null,
                productId: null,
                productVariationId: viewModel.id,
                deliveryUserId: null,
                onlyMine: false,
                itemCount: 1,
                withAverageRating: true,
                withRatingCount: true,
                onBack: () {},
              ),

              // Price
              AppPriceOverrideWidget(
                basePrice: price,
                priceOverride: priceOverride,
                isRow: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
