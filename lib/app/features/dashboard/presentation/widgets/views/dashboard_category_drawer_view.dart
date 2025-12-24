import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/enum/dashboard_options_type_enum.dart';
import '../../providers/dashboard_controller_provider.dart';
import '../dashboard_root_category_widget.dart';
import '../dashboard_sub_category_featured_spec_widget.dart';
import '../dashboard_sub_category_widget.dart';

class DashboardCategoryDrawerView extends ConsumerWidget {
  const DashboardCategoryDrawerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedCategory = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.selectedCategory,
      ),
    );

    return AppContainerWidget(
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding10,
      ),
      child: SafeArea(
        child: ListView(
          children: [
            Row(
              children: [
                // Back
                AppIconButtonWidget(
                  width: AppDimensions.width20,
                  height: AppDimensions.height20,
                  iconSize: AppDimensions.iconSize20,
                  iconData: Icons.arrow_back_ios,
                  isCircular: true,
                  onTap: () {
                    final controller = ref.read(
                      dashboardControllerProvider.notifier,
                    );
                    controller.updateCurrentOptions(
                      currentOptions: DashboardOptionsTypeEnum.root,
                    );
                  },
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Title
                Expanded(
                  child: AppTextWidget(
                    selectedCategory?.title ?? context.localization.category,
                    fontWeight: FontWeight.w800,
                    // textColor: context.theme.colorScheme.primary,
                  ),
                ),
              ],
            ),

            // Divider
            const AppDividerWidget(
              color: AppColors.gray03,
              top: AppDimensions.marginOrPadding20,
              bottom: AppDimensions.marginOrPadding10,
            ),

            // Go to root category
            DashboardRootCategoryWidget(
              category: selectedCategory,
            ),

            // Divider
            // if ((selectedCategory?.children).isNotNullOrEmpty)
            //   const AppDividerWidget(
            //     color: AppColors.gray03,
            //   ),

            // Go to sub categories
            if ((selectedCategory?.children).isNotNullOrEmpty)
              for (final subCategory in selectedCategory!.children!)
                ...() {
                  return <Widget>[
                    // Divider
                    const AppDividerWidget(
                      color: AppColors.gray03,
                      top: AppDimensions.marginOrPadding10,
                      bottom: AppDimensions.marginOrPadding10,
                    ),

                    // Sub category
                    DashboardSubCategoryWidget(
                      category: subCategory,
                    ),

                    if ((subCategory.specs).isNotNullOrEmpty)
                      for (final spec in subCategory.specs!)
                        if (spec is SelectableCategorySpec && spec.featuredAsChildCategory == true)
                          for (final value in spec.values!)
                            // Sub category featured spec
                            DashboardSubCategoryFeaturedSpecWidget(
                              category: subCategory,
                              spec: spec,
                              selectableValue: value,
                            ),
                  ];
                }(),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),
          ],
        ),
      ),
    );
  }
}