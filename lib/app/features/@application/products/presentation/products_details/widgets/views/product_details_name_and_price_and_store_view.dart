import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/products/core/enum/product_type_enum.dart';
import 'package:ads_mah_mobile/app/features/@application/reviews/core/constants/enums/reviews_type_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/reviews/app_to_reviews_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';
import 'product_details_price_view.dart';

class ProductDetailsNameAndPriceAndStoreView extends ConsumerWidget {
  const ProductDetailsNameAndPriceAndStoreView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final productViewModel = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.productViewModel,
      ),
    );

    final name = productViewModel.name;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Name
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // AppTextWidget(
              //   name,
              //   fontSize: context.theme.textTheme.headlineMedium!.fontSize,
              //   fontWeight: context.theme.textTheme.headlineMedium!.fontWeight,
              //   textColor: context.theme.textTheme.headlineMedium!.color,
              //   // textDirection: name.textDirection,
              // ),
              //
              // // Space
              // Gap(
              //   AppDimensions.marginOrPadding04,
              // ),

              //Rating
              if (productViewModel.data.type == ProductTypeEnum.simple.key)
                AppToReviewsWidget(
                  reviewInfo: productViewModel.data.reviewInfo,
                  title: name,
                  type: ReviewsTypeEnum.product.key,
                  orderId: null,
                  storeId:null,
                  productId: productViewModel.data.id,
                  productVariationId: null,
                  deliveryUserId: null,
                  onlyMine: false,
                  itemCount: 1,
                  withAverageRating: true,
                  withRatingCount: true,
                  onBack: () {},
                ),

              // Space
              Gap(
                AppDimensions.marginOrPadding04,
              ),
            ],
          ),
        ),

        // Price
        ProductDetailsPriceView(),
      ],
    ).addMargin(
      bottom: AppDimensions.marginOrPadding10,
    );
  }
}
