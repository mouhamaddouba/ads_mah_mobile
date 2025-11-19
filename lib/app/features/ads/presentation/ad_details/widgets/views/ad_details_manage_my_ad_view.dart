import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';

class AdDetailsManageMyAdView extends ConsumerWidget {
  const AdDetailsManageMyAdView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.read(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    // TODO: After fixing user getter not having to call it each time from api
    // final authService = ref.read(
    //   authServiceProvider,
    // );
    final isCurrentUserAd = false;
    // viewModel.data.username! == authService.user.username;

    if (isCurrentUserAd) {
      return const SizedBox.shrink();
    }

    return AppContainerWidget(
      width: double.infinity,
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      border: Border.all(
        width: AppDimensions.borderWidth,
        color: AppColors.gray03,
      ),
      child: Column(
        children: [
          // Manage my ad title
          AppTextWidget(
            context.localization.manageMyClassifiedAd,
            fontSize: AppDimensions.fontSize16,
            fontWeight: FontWeight.w800,
          ),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding30,
          ),

          // Pause ad
          AppTextWidget(
            context.localization.temporarilyPauseAdPublication,
            textColor: AppColors.gray10,
            fontWeight: FontWeight.w800,
            prefix: AppIconWidget(
              iconData: Icons.pause_circle_outline,
              color: AppColors.gray10,
            ),
            withBackground: true,
            onWidgetTap: () {},
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Edit ad
          AppTextWidget(
            context.localization.editAd,
            textColor: AppColors.gray10,
            fontWeight: FontWeight.w800,
            prefix: AppIconWidget(
              iconData: Icons.edit_outlined,
              color: AppColors.gray10,
            ),
            withBackground: true,
            onWidgetTap: () {},
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Delete ad
          AppTextWidget(
            context.localization.deleteAd,
            textColor: AppColors.red01,
            fontWeight: FontWeight.w800,
            prefix: AppIconWidget(
              iconData: Icons.delete_outlined,
              color: AppColors.red01,
            ),
            withBackground: true,
            onWidgetTap: () {},
          ),
        ],
      ),
    );
  }
}