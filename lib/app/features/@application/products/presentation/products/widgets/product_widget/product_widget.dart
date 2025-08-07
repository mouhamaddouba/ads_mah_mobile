import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/favorites/core/constants/enums/favorite_types_enum.dart';
import '../../providers/product_index_provider.dart';
import '../../routing/products_routing.dart';
import 'package:ads_mah_mobile/app/features/@application/reviews/core/constants/enums/reviews_type_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_favorite_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_price_override_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/reviews/app_to_reviews_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/products_controller_provider.dart';
import 'product_images_widget.dart';

class ProductWidget extends ConsumerWidget {
  const ProductWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      productsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      productsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      productIndexProvider,
    );

    final productViewModel = viewModels[index];

    final id = productViewModel.data.id;

    final isShowMap = ref.watch(
      productsControllerProvider.select(
        (value) => value.isShowMap,
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: isShowMap ? context.theme.colorScheme.surface : AppColors.transparent,
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
      ),
      child: AppRippleWidget(
        onTap: () {
          if (id.isEmpty) {
            return;
          }
          // context.productsToProductDetails(
          //   id: id,
          // );
        },
        child: AppSkeletonizerWidget(
          isLoading: isLoading,
          child: Padding(
            padding: isShowMap
                ? EdgeInsets.all(
                    AppDimensions.marginOrPadding10,
                  )
                : EdgeInsets.zero,
            child: SizedBox(
              width: isShowMap ? context.width * 0.9 : null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Images
                  ProductImagesWidget(),

                  // Space
                  Gap(
                    AppDimensions.marginOrPadding08,
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name and Favorite
                        Row(
                          children: [
                            // Name
                            Expanded(
                              child: AppTextWidget(
                                productViewModel.data.name,
                                fontSize: context.theme.textTheme.titleLarge?.fontSize,
                                fontWeight: context.theme.textTheme.titleLarge?.fontWeight,
                                maxLines: 1,
                              ),
                            ),

                            // Space
                            Gap(
                              AppDimensions.marginOrPadding08,
                            ),

                            // Favorite
                            AppFavoriteIconWidget(
                              itemType: FavoriteTypesEnum.product.key,
                              itemId: productViewModel.data.id,
                              isSelected: productViewModel.data.isFavorite,
                              withBackground: false,
                            ),
                          ],
                        ).addMargin(
                          bottom: AppDimensions.marginOrPadding02,
                        ),

                        // Rating
                        AppToReviewsWidget(
                          reviewInfo: productViewModel.data.reviewInfo,
                          title: productViewModel.data.name,
                          type: ReviewsTypeEnum.product.key,
                          orderId: null,
                          storeId: null,
                          productId: productViewModel.data.id,
                          productVariationId: null,
                          deliveryUserId: null,
                          onlyMine: false,
                          itemCount: 1,
                          withAverageRating: true,
                          withRatingCount: true,
                          onBack: () {},
                        ).addMargin(
                          bottom: AppDimensions.marginOrPadding02,
                        ),

                        // Brief
                        if (productViewModel.data.brief.isNotNullOrEmpty)
                          SizedBox(
                            width: context.width - AppDimensions.width140,
                            child: AppTextWidget(
                              productViewModel.data.brief!,
                              fontSize: context.theme.textTheme.titleSmall?.fontSize,
                              maxLines: 2,
                            ),
                          ).addMargin(
                            bottom: AppDimensions.marginOrPadding02,
                          ),

                        // Price
                        AppPriceOverrideWidget(
                          isRow: true,
                          basePrice: productViewModel.basePrice,
                          basePriceFontSize: context.theme.textTheme.titleMedium?.fontSize,
                          basePriceFontWeight: FontWeight.w700,
                          priceOverride: productViewModel.priceOverride,
                          priceOverrideFontSize: context.theme.textTheme.titleMedium?.fontSize,
                          priceOverrideFontWeight: FontWeight.w700,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
