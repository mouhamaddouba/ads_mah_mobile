import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_slider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_index_provider.dart';
import '../../providers/products_controller_provider.dart';

class ProductImagesWidget extends ConsumerWidget {
  const ProductImagesWidget({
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

    final index = ref.watch(
      productIndexProvider,
    );

    final productViewModel = viewModels[index];

    final imagesUrls = productViewModel.imagesUrls;
    final imagesUrlsIsEmpty = imagesUrls?.isEmpty ?? true;

    // if (imagesUrls?.isEmpty == true || imagesUrls == null) {
    //   imagesUrls?.add(
    //     AppAssets.getInstance().logoColored,
    //   );
    // }

    return Stack(
      children: [
        // Images
        ClipRRect(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
          child: SizedBox(
            width: AppDimensions.width100,
            height: AppDimensions.height100,
            child: !imagesUrlsIsEmpty
                ? AppImageSliderWidget(
                    imagesUrls: imagesUrls ?? [],
                    withOverlay: true,
                    activeImageIndex: 0,
                    withDotsIndicator: false,
                    onPageChanged: (
                      int index,
                    ) {},
                    indicatorEnd: AppDimensions.marginOrPadding10,
                    indicatorBottom: AppDimensions.marginOrPadding10,
                  )
                : AppImageWidget(
                    path: AppAssets.getInstance().logoColored,
                    paddingValue: AppDimensions.marginOrPadding10,
                    backgroundColor: Colors.black38.applyOpacity(
                      value: AppConstants.opacity_03,
                    ),
                  ),
          ),
        ),

        // Favorite
        // PositionedDirectional(
        //   top: AppDimensions.marginOrPadding08,
        //   end: AppDimensions.marginOrPadding08,
        //   child: AppFavoriteIconWidget(
        //     itemType: FavoriteTypesEnum.product.key,
        //     itemId: productViewModel.data.id,
        //     isSelected: productViewModel.data.isFavorite,
        //     withBackground: false,
        //   ),
        // ),
      ],
    );
  }
}
