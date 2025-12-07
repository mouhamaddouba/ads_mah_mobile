import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_filter_options_type_enum.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_filter_controller_provider.dart';

class AdsFilterCategoryWidget extends ConsumerWidget {
  final bool isRoot;
  final bool isChooseAllOrThisCategory;
  final Category? category;

  const AdsFilterCategoryWidget({
    super.key,
    this.isRoot = false,
    this.isChooseAllOrThisCategory = false,
    this.category,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedCategoryFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedCategoryFilter,
      ),
    );

    return AppContainerWidget(
      padding: EdgeInsetsDirectional.zero,
      borderRadius: AppDimensions.zero,
      child: Row(
        children: [
          // Selected category
          Expanded(
            child: AppTextWidget(
              isChooseAllOrThisCategory
                  ? isRoot
                      ? context.localization.all
                      : category?.title ?? context.localization.category
                  : isRoot
                      ? selectedCategoryFilter.hierarchyRank == 0
                          ? context.localization.all
                          : selectedCategoryFilter.title ?? context.localization.category
                      : category?.title ?? context.localization.category,
            ),
          ),

          // Arrow
          AppIconWidget(
            iconData: Icons.arrow_forward_ios,
          ),
        ],
      ),
      onTap: () {
        final controller = ref.read(
          adsFilterControllerProvider.notifier,
        );
        controller.updateSelectedCategoryFilter(
          category: isRoot
              ? Category.defaultObj().copyWith(
                  hierarchyRank: 0,
                )
              : category!,
        );

        if (isChooseAllOrThisCategory) {
          controller.updateCurrentFilterOptions(
            currentFilterOptions: AdsFilterOptionsTypeEnum.root,
          );
          return;
        }

        if (category?.children.isNullOrEmpty ?? false) {
          controller.updateCurrentFilterOptions(
            currentFilterOptions: AdsFilterOptionsTypeEnum.root,
          );
          return;
        }

        if (isRoot) {
          controller.updateCurrentFilterOptions(
            currentFilterOptions: AdsFilterOptionsTypeEnum.category,
          );
        }
      },
    );
  }
}