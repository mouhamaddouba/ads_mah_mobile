import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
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
  final bool isWithGoToUserProfile;
  final bool isWithPostedAdCount;
  final bool isWithFollow;
  final bool isWithMemberSince;
  final bool isWithLastSeenAt;

  const UserInfoWidget({
    super.key,
    required this.userInfo,
    this.isWithBorder = true,
    this.isWithGoToUserProfile = true,
    this.isWithPostedAdCount = true,
    this.isWithFollow = false,
    this.isWithMemberSince = false,
    this.isWithLastSeenAt = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final viewModel = UserInfoViewModel(
      data: userInfo,
    );

    final profilePictureUri = viewModel.data.profilePictureUri;
    final username = viewModel.data.username!;
    final postedAdCount = viewModel.data.postedAdCount!;
    final memberSince = viewModel.data.memberSince!;
    final lastSeenAt = viewModel.data.lastSeenAt!;
    final isOnline = viewModel.data.isOnline!;

    // TODO: After fixing user getter not having to call it each time from api
    // final authService = ref.read(
    //   authServiceProvider,
    // );
    final isCurrentUserAd = false;
    // viewModel.data.username! == authService.user.username;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Stack(
              children: [
                // Avatar
                AppImageWidget(
                  path: profilePictureUri ?? appAssets.user,
                  backgroundColor: profilePictureUri != null ? null : AppColors.gray10,
                  isPadding: profilePictureUri == null,
                  paddingValue:
                      profilePictureUri != null ? AppDimensions.zero : AppDimensions.marginOrPadding20,
                  height: AppDimensions.height100,
                  width: AppDimensions.width100,
                  radius: AppDimensions.radius100,
                  isRounded: true,
                  isCircle: true,
                  isCenter: true,
                  fit: BoxFit.cover,
                  disablePreview: false,
                ),

                // Online indicator
                // TODO: Online status management
                if (isCurrentUserAd || isOnline)
                  PositionedDirectional(
                    bottom: AppDimensions.zero,
                    end: AppDimensions.zero,
                    child: AppContainerWidget(
                      width: AppDimensions.width28,
                      height: AppDimensions.height28,
                      borderRadius: AppDimensions.radius28,
                      color: AppColors.green07,
                      border: Border.all(
                        color: context.theme.colorScheme.surface,
                        width: AppDimensions.thickness04,
                      ),
                    ),
                  ),
              ],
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
                      if (isWithPostedAdCount)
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

            // Go to user profile
            if (isWithGoToUserProfile)
              AppIconButtonWidget(
                iconData: Icons.arrow_forward_ios,
                onTap: () {},
                isCircular: true,
              ),

            // Follow
            if (isWithFollow && !isCurrentUserAd)
              AppButtonWidget(
                text: context.localization.follow,
                onPressed: () {},
                isGradient: false,
                isBordered: true,
                borderColor: context.theme.colorScheme.onSurface,
                color: AppColors.transparent,
                textColor: context.theme.colorScheme.onSurface,
                fontWeight: FontWeight.w400,
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding10,
                ),
              )
          ],
        ),

        // Member since
        if (isWithMemberSince)
          AppTextWidget(
            '${context.localization.memberSince} $memberSince',
            textColor: AppColors.gray02,
            backgroundColor: context.theme.colorScheme.primary,
            prefix: AppIconWidget(
              iconData: Icons.event_available,
              size: AppDimensions.iconSize20,
              color: AppColors.gray02,
            ),
          ).addMargin(
            top: AppDimensions.marginOrPadding24,
          ),

        // Last seen at
        if (isWithLastSeenAt && !isCurrentUserAd)
          AppTextWidget(
            '${context.localization.lastSeenAt} $lastSeenAt',
            textColor: AppColors.gray02,
            backgroundColor: context.theme.colorScheme.primary,
            prefix: AppIconWidget(
              iconData: Icons.history,
              size: AppDimensions.iconSize20,
              color: AppColors.gray02,
            ),
          ).addMargin(
            top: isWithMemberSince ? AppDimensions.marginOrPadding10 : AppDimensions.marginOrPadding24,
          ),
      ],
    );

    return !isWithBorder
        ? content
        : AppContainerWidget(
            padding: EdgeInsetsDirectional.all(
              AppDimensions.marginOrPadding16,
            ),
            border: Border.all(
              width: AppDimensions.borderWidth,
              color: AppColors.gray03,
            ),
            child: content,
          );
  }
}