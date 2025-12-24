import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_overlay_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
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

    final viewModel = ref.watch(
      categoryWidgetViewModelProvider,
    );

    final imageUrl = viewModel.data.imageUrl;
    final title = viewModel.data.title;

    return AppSkeletonizerWidget(
      isLoading: isLoadingCategoryViewModels,
      child: Stack(
        children: [
          // Image
          AppSkeletonizerWidget(
            isLoading: isLoadingCategoryViewModels,
            isIgnore: true,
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
            isShade: true,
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

          // Container (Image overlay prevents pressing)
          AppSkeletonizerWidget(
            isLoading: isLoadingCategoryViewModels,
            isIgnore: true,
            child: AppRippleWidget(
              highlightColor: AppColors.gray03.applyOpacity(
                value: AppConstants.opacity_02,
              ),
              onTap: () async {
                final controller = ref.read(
                  categoriesControllerProvider.notifier,
                );
                controller.toAdsSearch(
                  categoryId: viewModel.data.id!,
                );
              },
              child: AppContainerWidget(
                width: AppDimensions.width200,
                height: AppDimensions.height120,
                color: AppColors.transparent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}