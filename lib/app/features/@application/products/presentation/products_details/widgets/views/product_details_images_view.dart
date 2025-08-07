import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_slider_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsImagesView extends ConsumerWidget {
  const ProductDetailsImagesView({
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

    final imagesUrls = productViewModel.imagesUrls;

    if (imagesUrls?.isEmpty == true || imagesUrls == null) {
      imagesUrls?.add(
        AppAssets.getInstance().logoColored,
      );
    }

    return AppContainerWidget(
      padding: EdgeInsets.zero,
      radiusTopStart: false,
      radiusTopEnd: false,
      width: context.width,
      height: context.height * 0.35,
      child: Stack(
        children: [
          // Images
          AppImageSliderWidget(
            imagesUrls: imagesUrls ?? [],
            activeImageIndex: 0,
            // activeImage,
            disableImagePreview: false,
            withOverlay: true,
            withDotsIndicator: true,
            onPageChanged: (
              int index,
            ) {},
            indicatorEnd: AppDimensions.marginOrPadding16,
            indicatorBottom: AppDimensions.marginOrPadding16,
          ),

          // Back
          // PositionedDirectional(
          //   start: AppDimensions.marginOrPadding16,
          //   top: AppDimensions.marginOrPadding40,
          //   child: AppBackWidget(
          //     backgroundColor: context.theme.colorScheme.secondary.applyOpacity(
          //       value: AppConstants.opacity_01,
          //     ),
          //     color: context.theme.colorScheme.onPrimary,
          //   ),
          // ),

          // Back
          // PositionedDirectional(
          //   top: AppDimensions.marginOrPadding40,
          //   end: AppDimensions.marginOrPadding16,
          //   child: AppToCartWidget(
          //     backgroundColor: context.theme.colorScheme.primary.applyOpacity(),
          //     isFilled: true,
          //   ),
          // ),
        ],
      ),
    );
  }
}
