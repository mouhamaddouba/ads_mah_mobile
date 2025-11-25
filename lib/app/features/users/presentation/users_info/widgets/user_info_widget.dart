import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/user_info.dart';
import '../providers/users_info_controller_provider.dart';
import '../view_models/user_info_view_model.dart';
import 'views/user_info_follow_button_view.dart';

class UserInfoWidget extends ConsumerWidget {
  final UserInfo userInfo;
  final bool isCurrentUser;
  final bool isWithBorder;
  final bool isWithGoToUserProfile;
  final bool isWithPostedAdCount;
  final bool isWithComplaint;
  final bool isWithFollow;
  final bool isWithBio;
  final bool isWithMemberSince;
  final bool isWithLastSeenAtForced;
  final bool isWithLastSeenAt;
  final bool isWithAddress;
  final int currentUserId;

  const UserInfoWidget({
    super.key,
    required this.isCurrentUser,
    required this.userInfo,
    this.isWithBorder = true,
    this.isWithGoToUserProfile = true,
    this.isWithPostedAdCount = true,
    this.isWithComplaint = false,
    this.isWithFollow = false,
    this.isWithBio = false,
    this.isWithMemberSince = false,
    this.isWithLastSeenAtForced = false,
    this.isWithLastSeenAt = false,
    this.isWithAddress = false,
    required this.currentUserId,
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
    final bio = viewModel.data.bio;
    final memberSince = viewModel.data.memberSince!;
    final lastSeenAt = viewModel.data.lastSeenAt!;
    final address = viewModel.data.address;
    final isOnline = viewModel.data.isOnline!;
    final id = viewModel.data.id!;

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
                      profilePictureUri != null ? AppDimensions.zero : AppDimensions.marginOrPadding12,
                  height: AppDimensions.height60,
                  width: AppDimensions.width60,
                  radius: AppDimensions.radius60,
                  isRounded: true,
                  isCircle: true,
                  isCenter: true,
                  fit: BoxFit.cover,
                  disablePreview: false,
                  onPressed: () {
                    final controller = ref.read(
                      usersInfoControllerProvider.notifier,
                    );
                    controller.toUserDetails(
                      userId: id,
                    );
                  },
                ),

                // Online indicator
                // TODO: Online status management
                if (isCurrentUser || isOnline)
                  PositionedDirectional(
                    bottom: AppDimensions.zero,
                    end: AppDimensions.zero,
                    child: AppContainerWidget(
                      width: AppDimensions.width20,
                      height: AppDimensions.height20,
                      borderRadius: AppDimensions.radius20,
                      color: AppColors.green07,
                      border: Border.all(
                        color: context.theme.colorScheme.surface,
                        width: AppDimensions.thickness03,
                      ),
                    ),
                  ),
              ],
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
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
                    onTap: () {
                      final controller = ref.read(
                        usersInfoControllerProvider.notifier,
                      );
                      controller.toUserDetails(
                        userId: id,
                      );
                    },
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding10,
                  ),

                  // Info
                  Row(
                    children: [
                      // TODO: Ratings?
                      // Ratings star icon
                      AppIconWidget(
                        iconData: Icons.star,
                        color: AppColors.yellow01,
                      ),

                      // Ratings number
                      AppTextWidget(
                        '5',
                        fontWeight: FontWeight.w800,
                        children: [
                          AppTextWidget(
                            ' (10)',
                          ),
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

            // Complaint
            if (isWithComplaint && !isCurrentUser)
              AppIconButtonWidget(
                iconData: Icons.flag_outlined,
                width: AppDimensions.width40,
                height: AppDimensions.height40,
                color: context.theme.colorScheme.onSurface,
                isCircular: true,
                isWithBorder: true,
                onTap: () {
                  // TODO: Complaint
                },
              ),

            // Complaint space
            if (isWithComplaint && !isCurrentUser)
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

            if (isWithGoToUserProfile)
              AppIconButtonWidget(
                iconData: Icons.arrow_forward_ios,
                color: context.theme.colorScheme.onSurface,
                onTap: () {
                  final controller = ref.read(
                    usersInfoControllerProvider.notifier,
                  );
                  controller.toUserDetails(
                    userId: id,
                  );
                },
                isCircular: true,
              ),

            // Follow
            if (isWithFollow && !isCurrentUser)
              UserInfoFollowButtonView(
                userInfo: userInfo,
                currentUserId: currentUserId,
              ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding14,
        ),

        // Bio
        if (isWithBio)
          AppTextWidget(
            bio ?? context.localization.bio,
          ).addMargin(
            top: AppDimensions.marginOrPadding10,
          ),

        // Member since
        if (isWithMemberSince)
          AppTextWidget(
            '${context.localization.memberSince} $memberSince',
            textColor: AppColors.gray02,
            prefix: AppIconWidget(
              iconData: Icons.event_available,
              size: AppDimensions.iconSize20,
              color: AppColors.gray02,
            ),
          ).addMargin(
            top: AppDimensions.marginOrPadding10,
          ),

        // Last seen at
        if (isWithLastSeenAtForced || (isWithLastSeenAt && !isCurrentUser))
          AppTextWidget(
            '${context.localization.lastSeenAt} $lastSeenAt',
            textColor: AppColors.gray02,
            prefix: AppIconWidget(
              iconData: Icons.history,
              size: AppDimensions.iconSize20,
              color: AppColors.gray02,
            ),
          ).addMargin(
            top: AppDimensions.marginOrPadding10,
          ),

        // Address
        if (isWithAddress && (address?.isNotNullOrEmpty ?? false))
          AppTextWidget(
            address ?? context.localization.address,
            textColor: AppColors.gray02,
            prefix: AppIconWidget(
              iconData: Icons.location_on_outlined,
              size: AppDimensions.iconSize20,
              color: AppColors.gray02,
            ),
          ).addMargin(
            top: AppDimensions.marginOrPadding10,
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