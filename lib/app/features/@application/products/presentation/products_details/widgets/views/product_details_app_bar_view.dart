import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/favorites/core/constants/enums/favorite_types_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_favorite_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_sliver_app_bar_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/product_details_controller_provider.dart';
import 'product_details_images_view.dart';

class ProductDetailsAppBarView extends ConsumerWidget {
  final ScrollController? scrollController;

  const ProductDetailsAppBarView({
    super.key,
    required this.scrollController,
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

    return AppSliverAppBarWidget(
      scrollController: scrollController,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      expandedBarHeight: context.height * 0.30,
      flexibleSpaceBarWidget: ProductDetailsImagesView(),

      titleBuilder: (
        Color? actionBackgroundColor,
        Color? actionColor,
      ) {
        return AppTextWidget(
          productViewModel.name,
          fontSize: context.theme.textTheme.titleLarge?.fontSize,
          fontWeight: context.theme.textTheme.titleLarge?.fontWeight,
          textColor: actionColor,
          maxLines: 1,
          // onTap: () {
          //   context.productDetailsToStoreDashboard(
          //     categoryTypeId: null,
          //     store: productViewModel.data.store?.toStore ?? Store.defaultObj(),
          //   );
          // },
        );
      },
      prefixBuilder: (
        Color? actionBackgroundColor,
        Color? actionColor,
      ) {
        return AppBackWidget(
          // backgroundColor: AppColors.transparent,
          backgroundColor: actionBackgroundColor,
          color: actionColor,
        );
      },
      suffixBuilder: (
        Color? actionBackgroundColor,
        Color? actionColor,
      ) {
        return Row(
          children: [
            // Favorite
            AppFavoriteIconWidget(
              itemType: FavoriteTypesEnum.product.key,
              itemId: productViewModel.data.id,
              isSelected: productViewModel.data.isFavorite,
              withBackground: true,
              // backgroundColor: AppColors.transparent,
              backgroundColor: actionBackgroundColor,
            ),

            // Space
            Gap(
              AppDimensions.marginOrPadding10,
            ),
          ],
        );
      },
      // title: productViewModel.name,
    );
  }
}
