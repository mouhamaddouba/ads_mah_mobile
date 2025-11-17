import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/view_models/user_info_view_model.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_info_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/ad_details_ad_images_view.dart';

class AdDetailsContent extends StatelessWidget {
  const AdDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ListView(
      children: [
        // Ad images
        const AdDetailsAdImagesView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Rest of components with margin
        AppSkeletonizerWidget(
          isLoading: false,
          child: AppContainerWidget(
            padding: EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ad title
                Consumer(
                  builder: (
                    BuildContext context,
                    WidgetRef ref,
                    Widget? child,
                  ) {
                    return AppTextWidget(
                      'فرن هاي لايف' ?? context.localization.title,
                      fontSize: AppDimensions.fontSize24,
                    );
                  },
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Ad price
                Consumer(
                  builder: (
                    BuildContext context,
                    WidgetRef ref,
                    Widget? child,
                  ) {
                    return AppTextWidget(
                      '10,000 ل.س.',
                      fontSize: AppDimensions.fontSize18,
                    );
                  },
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Ad location
                Consumer(
                  builder: (
                    BuildContext context,
                    WidgetRef ref,
                    Widget? child,
                  ) {
                    return AppTextWidget(
                      'موقع تجريبي',
                      fontSize: AppDimensions.fontSize14,
                      fontWeight: FontWeight.w600,
                      isChip: true,
                      withBackground: true,
                      backgroundColor: AppColors.blue02,
                      prefix: AppIconWidget(
                        iconData: Icons.my_location,
                        size: AppDimensions.iconSize18,
                      ),
                      isFlexible: true,
                    );
                  },
                ),

                // Divider
                AppDividerWidget(
                  color: context.theme.colorScheme.onSurface,
                  height: AppDimensions.marginOrPadding60,
                ),

                // Publisher user
                UserInfoWidget(
                  viewModel: UserInfoViewModel.defaultObj(),
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                // Ad description title
                AppTextWidget(
                  context.localization.description,
                  fontSize: AppDimensions.fontSize24,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Ad description
                Consumer(
                  builder: (
                    BuildContext context,
                    WidgetRef ref,
                    Widget? child,
                  ) {
                    return AppTextWidget(
                      'هذا وصف تجريبي وصف وصف وصف وصف وصف وصف وصف وصف وصف وصف وصف وصف',
                      fontSize: AppDimensions.fontSize18,
                    );
                  },
                ),

                // Divider
                AppDividerWidget(
                  color: context.theme.colorScheme.onSurface,
                  height: AppDimensions.marginOrPadding60,
                ),

                //
              ],
            ),
          ),
        ),
      ],
    );
  }
}