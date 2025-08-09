import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/category.dart';
import '../providers/categories_select_controller_provider.dart';
import '../providers/categories_select_index_provider.dart';

class CategorySelectWidget extends ConsumerWidget {
  final void Function(
    List<Category> categories,
  )? onSelect;

  const CategorySelectWidget({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    var selectedCategories = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.selectedCategories,
      ),
    );

    final index = ref.watch(
      categoriesSelectIndexProvider,
    );

    final isLoading = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];
    final category = viewModel.data;
    final isSelected = viewModels[index].isSelected;
    final name = category.name ?? '';

    final imagePath = category.image?.fullUrl.toResourcesUploadsUrl;
    final imageIsNullOrEmpty = imagePath.isNullOrEmpty;

    final appAssets = ref.read(
      appAssetsProvider,
    );

    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: AppDimensions.width70,
        maxWidth: AppDimensions.width70,
      ),
      child: AppSkeletonizerWidget(
        isLoading: isLoading,
        child: Column(
          children: [
            // Image
            AppImageWidget(
              path: imagePath ?? appAssets.logoColored,
              width: AppDimensions.width60,
              height: AppDimensions.width60,
              fit: imageIsNullOrEmpty ? BoxFit.contain : BoxFit.contain,
              backgroundColor: context.theme.colorScheme.primary.applyOpacity(),
              isCircle: true,
              paddingValue: AppDimensions.marginOrPadding16,
              radius: AppDimensions.width60,
              // border: isSelected
              //     ? Border.all(
              //         width: AppDimensions.thickness03,
              //         color: context.theme.colorScheme.primary,
              //       )
              //     : null,
              // borderPadding: isSelected
              //     ? EdgeInsetsDirectional.all(
              //         AppDimensions.marginOrPadding04,
              //       )
              //     : null,
              onPressed: () {
                final controller = ref.read(
                  categoriesSelectControllerProvider.notifier,
                );
                controller.select(
                  index: index,
                );

                selectedCategories = ref
                    .read(
                      categoriesSelectControllerProvider,
                    )
                    .selectedCategories;

                onSelect?.call(
                  selectedCategories,
                );
              },
            ),

            // Name
            AppTextWidget(
              name,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
