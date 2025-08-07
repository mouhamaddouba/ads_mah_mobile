import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/category.dart';
import '../providers/categories_controller_provider.dart';
import '../providers/categories_index_provider.dart';

class CategoryWidget extends ConsumerWidget {
  static const crossAxisCount = 4;
  static const crossAxisSpacing = AppDimensions.marginOrPadding10;

  final void Function(
    Category category,
  )? onSelect;

  const CategoryWidget({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      categoriesControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      categoriesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      categoriesIndexProvider,
    );

    final itemWidth = (context.width - ((crossAxisCount - 1) * crossAxisSpacing)) / crossAxisCount;
    final viewModel = viewModels[index];
    final category = viewModel.data;
    // final isSelected = viewModels[index].isSelected;
    final name = category.name ?? '';

    final categoryType = viewModel.data;

    final isImageNotNull = categoryType.image != null;
    final image = isImageNotNull ? categoryType.image?.fullUrl.toResourcesUploadsUrl : AppAssets.getInstance().logoColored;

    return AppSkeletonizerWidget(
      isLoading: isLoading,
      child: AppRippleWidget(
        onTap: () {
          final controller = ref.read(
            categoriesControllerProvider.notifier,
          );
          controller.selectCategory(
            index: index,
          );

          onSelect?.call(
            categoryType,
          );
        },
        child: Column(
          children: [
            // Image
            Flexible(
              child: AppImageWidget(
                path: image,
                width: double.infinity,
                color: isImageNotNull ? null : context.theme.colorScheme.primary,
                isRounded: true,
                backgroundColor: isImageNotNull ? AppColors.transparent : context.theme.colorScheme.secondary,
                fit: isImageNotNull || isLoading ? BoxFit.cover : BoxFit.contain,
              ),
            ),

            // Name
            AppTextWidget(
              name,
              // withBorder: isSelected,
              textAlign: TextAlign.center,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
