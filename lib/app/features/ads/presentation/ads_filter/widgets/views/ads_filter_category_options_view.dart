import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_filter_controller_provider.dart';
import '../ads_filter_category_widget.dart';

class AdsFilterCategoryOptionsView extends ConsumerWidget {
  final List<Category>? categories;

  const AdsFilterCategoryOptionsView({
    super.key,
    required this.categories,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final categoryIdToCategory = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.categoryIdToCategory,
      ),
    );

    final parentCategory = categoryIdToCategory[categories?.firstOrNull?.parent?.id ?? -1];

    return AppContainerWidget(
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding10,
      ),
      child: ListView(
        children: [
          // Title
          AppTextWidget(
            parentCategory?.title ?? context.localization.categories,
            fontWeight: FontWeight.w800,
            textAlign: TextAlign.center,
          ),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          Column(
            spacing: AppDimensions.marginOrPadding10,
            children: [
              // All or this category
              AdsFilterCategoryWidget(
                isRoot: parentCategory == null,
                isChooseAllOrThisCategory: true,
                category: parentCategory,
              ),

              // Divider
              const AppDividerWidget(
                color: AppColors.gray03,
              ),

              // Categories
              if (categories.isNotNullOrEmpty)
                ...categories!.map(
                  (
                    Category category,
                  ) {
                    return AdsFilterCategoryWidget(
                      category: category,
                    );
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}