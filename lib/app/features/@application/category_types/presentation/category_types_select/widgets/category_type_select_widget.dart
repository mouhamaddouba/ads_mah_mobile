import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/category_type.dart';
import '../providers/category_types_select_controller_provider.dart';
import '../providers/category_types_select_index_provider.dart';

class CategoryTypeSelectWidget extends ConsumerWidget {
  final void Function(
    CategoryType categoryType,
  )? onSelect;

  const CategoryTypeSelectWidget({
    super.key,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      categoryTypesSelectControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      categoryTypesSelectControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      categoryTypesSelectIndexProvider,
    );

    final viewModel = viewModels[index];
    final categoryType = viewModel.data;
    final name = categoryType.name ?? '';
    final imagePath = categoryType.image?.fullUrl.toResourcesUploadsUrl;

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
              height: AppDimensions.height70,
              backgroundColor: context.theme.colorScheme.secondary,
              fit: BoxFit.cover,
              isRounded: true,
              radius: AppDimensions.radius08,
              onPressed: () {
                final controller = ref.read(
                  categoryTypesSelectControllerProvider.notifier,
                );
                controller.select(
                  index: index,
                );

                onSelect?.call(
                  categoryType,
                );
              },
            ),

            // Name
            AppTextWidget(
              name,
              // withBorder: isSelected,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
