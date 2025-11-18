import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_overlay_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/categories_controller_provider.dart';
import '../providers/category_widget_index_provider.dart';

class CategoryWidget extends ConsumerWidget {
  const CategoryWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.watch(
      appAssetsProvider,
    );

    final isLoadingCategoryViewModels = ref.watch(
      categoriesControllerProvider.select(
        (value) => value.isLoadingCategoryViewModels,
      ),
    );

    final index = ref.watch(
      categoryWidgetIndexProvider,
    );

    final viewModels = ref.watch(
      categoriesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];
    final imageUrl = viewModel.data.imageUrl;
    final title = viewModel.data.title;

    return AppSkeletonizerWidget(
      isLoading: isLoadingCategoryViewModels,
      child: Stack(
        children: [
          // Image
          AppSkeletonizerWidget(
            isLoading: isLoadingCategoryViewModels,
            isIgnoreWidget: true,
            child: AppImageWidget(
              path: imageUrl ?? appAssets.category,
              width: AppDimensions.width200,
              height: AppDimensions.height120,
              fit: BoxFit.cover,
              isRounded: true,
            ),
          ),

          // Bottom overlay
          AppSkeletonizerWidget(
            isLoading: isLoadingCategoryViewModels,
            isShadeWidget: true,
            child: const AppOverlayWidget(
              width: AppDimensions.width200,
              height: AppDimensions.height120,
              gradient: AppColors.linearGradientBlackBottomToCenter,
            ),
          ),

          // Title
          PositionedDirectional(
            bottom: AppDimensions.offset13,
            start: AppDimensions.offset10,
            end: AppDimensions.offset10,
            child: AppTextWidget(
              title ?? '',
              textAlign: TextAlign.center,
              textColor: AppColors.white01,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}