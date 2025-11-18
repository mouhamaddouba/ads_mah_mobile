import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/user_info.dart';
import '../view_models/user_info_view_model.dart';

class UserInfoWidget extends ConsumerWidget {
  final UserInfo userInfo;
  final bool isWithBorder;

  const UserInfoWidget({
    super.key,
    required this.userInfo,
    this.isWithBorder = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = UserInfoViewModel(
      data: userInfo,
    );

    final profilePictureUri = viewModel.data.profilePictureUri;
    final username = viewModel.data.username!;
    final postedAdCount = viewModel.data.postedAdCount!;

    return AppContainerWidget(
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      border: !isWithBorder
          ? null
          : Border.all(
              width: AppDimensions.borderWidth,
              color: AppColors.gray03,
            ),
      child: Row(
        children: [
          // Avatar
          if (profilePictureUri == null)
            AppIconWidget(
              iconData: Icons.person,
              size: AppDimensions.iconSize80,
              color: context.theme.primaryColor,
              withBackground: true,
              backgroundSize: AppDimensions.iconSize100,
              backgroundColor: AppColors.fillingSecondary,
            ),
          if (profilePictureUri != null)
            AppImageWidget(
              path: profilePictureUri,
              height: AppDimensions.height100,
              width: AppDimensions.width100,
              radius: AppDimensions.radius100,
              isCircle: true,
              // isRounded: true,
              isCenter: true,
              fit: BoxFit.cover,
              disablePreview: false,
            ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Username
                AppTextWidget(
                  username,
                  fontWeight: FontWeight.w800,
                  maxLines: 1,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Info
                Row(
                  children: [
                    // Star icon
                    AppIconWidget(
                      iconData: Icons.star,
                      color: AppColors.gold,
                    ),

                    // Rating?
                    AppTextWidget(
                      '5',
                      fontWeight: FontWeight.w800,
                      children: [
                        AppTextWidget(' (10)'),
                      ],
                    ),

                    // Space
                    const Gap(
                      AppDimensions.marginOrPadding04,
                    ),

                    // Posted ads count
                    Expanded(
                      child: AppTextWidget(
                        '$postedAdCount ${context.localization.classifiedAdsCount}',
                        textColor: AppColors.gray02,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Arrow button
          AppIconButtonWidget(
            iconData: Icons.arrow_forward_ios,
            onTap: () {},
            isCircular: true,
          ),
        ],
      ),
      onTap: () {},
    );
  }
}