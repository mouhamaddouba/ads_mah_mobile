import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/enum/dashboard_options_type_enum.dart';

class DashboardDrawerCategoriesView extends ConsumerWidget {
  const DashboardDrawerCategoriesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final rootCategories = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.rootCategories,
      ),
    );

    return ListView.separated(
      itemCount: rootCategories.length,
      separatorBuilder: (
        BuildContext context,
        int index,
      ) {
        return const Gap(
          AppDimensions.zero,
        );
      },
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        final category = rootCategories[index];

        return AppRippleWidget(
          highlightColor: context.theme.colorScheme.primary.applyOpacity(
            value: AppConstants.opacity_03,
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(
              AppDimensions.marginOrPadding10,
            ),
            child: Row(
              children: [
                // Image
                AppImageWidget(
                  path: category.imageUrl ?? appAssets.category,
                  height: AppDimensions.height30,
                  width: AppDimensions.width30,
                  radius: AppDimensions.radius05,
                  fit: BoxFit.cover,
                ),

                const Gap(
                  AppDimensions.marginOrPadding16,
                ),

                // Title
                AppTextWidget(
                  category.title ?? context.localization.category,
                  textColor: context.theme.colorScheme.onSurface,
                  fontSize: AppDimensions.fontSize16,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
          onTap: () {
            final controller = ref.read(
              dashboardControllerProvider.notifier,
            );
            controller.updateSelectedCategory(
              category: category,
            );
            controller.updateCurrentOptions(
              currentOptions: DashboardOptionsTypeEnum.category,
            );
          },
        );
      },
    );
  }
}