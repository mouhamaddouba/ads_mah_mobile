import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/dashboard_controller_provider.dart';

class DashboardRootCategoryWidget extends ConsumerWidget {
  final Category? category;
  const DashboardRootCategoryWidget({super.key, required this.category,});

  @override
  Widget build(BuildContext context, WidgetRef ref,) {
    return AppRippleWidget(
      highlightColor: context.theme.colorScheme.primary.applyOpacity(
        value: AppConstants.opacity_03,
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding10,
        ),
        child: AppTextWidget(
          category?.title ?? context.localization.category,
          fontWeight: FontWeight.w800,
          textColor: context.theme.colorScheme.primary,

        ),
      ),
      onTap: () {
        final controller = ref.read(
          dashboardControllerProvider.notifier,
        );
        controller.toAdsSearch(
          categoryId: category?.id,
        );

        context.closeDrawer();
      },
    );
  }
}