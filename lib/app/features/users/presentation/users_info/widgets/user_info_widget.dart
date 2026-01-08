import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/complaints/core/values/enums/complaint_target_type_enum.dart';
import 'package:ads_mah_mobile/app/features/complaints/presentation/complaints_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/extensions/user_info_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/user_info.dart';
import '../providers/users_info_controller_provider.dart';
import '../view_models/user_info_view_model.dart';
import 'views/user_info_follow_button_widget.dart';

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
  final int? currentUserId;
  final void Function(
    int userId,
    bool newIsFollowed,
  )?
  onUserFollowToggled;

  final bool isLoading;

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
    this.currentUserId,
    this.onUserFollowToggled,
    this.isLoading = false,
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
    final username = viewModel.data.username;
    final postedAdCount = viewModel.data.postedAdCount;
    final bio = viewModel.data.bio;
    final memberSince = viewModel.data.memberSince;
    final lastSeenSince = viewModel.data.lastSeenSince(
      ref: ref,
    );
    final address = viewModel.data.address;
    final isOnlineVisibilityActivated = viewModel.data.isOnlineVisibilityActivated;
    final isOnline = viewModel.data.isOnlineByLastSeenAt;
    final id = viewModel.data.id;
    final aggregateRating = viewModel.data.aggregateRating;
    final reviews = viewModel.data.reviews;

    final isOnlineIndicatorVisible =
        isCurrentUser || ((isOnlineVisibilityActivated ?? true) && (isOnline ?? false));
    final isPostedAdsCountVisible = isWithPostedAdCount;
    final isComplaintVisible = isWithComplaint && !isCurrentUser;
    final isGoToUserProfileVisible = isWithGoToUserProfile;
    final isFollowVisible = isWithFollow && !isCurrentUser;
    final isBioVisible = isWithBio;
    final isMemberSinceVisible = isWithMemberSince;
    final isLastSeenAtVisible =
        isWithLastSeenAtForced || (isWithLastSeenAt && !isOnlineIndicatorVisible);
    final isAddressVisible = isWithAddress && (address?.isNotNullOrEmpty ?? false);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Stack(
              children: [
                // Avatar
                AppSkeletonizerWidget(
                  isLoading: isLoading,
                  child: AppImageWidget(
                    path: profilePictureUri ?? appAssets.user,
                    backgroundColor: profilePictureUri != null ? null : AppColors.gray10,
                    isPadding: profilePictureUri == null,
                    paddingValue: profilePictureUri != null
                        ? AppDimensions.zero
                        : AppDimensions.marginOrPadding12,
                    height: AppDimensions.height60,
                    width: AppDimensions.width60,
                    radius: AppDimensions.radius60,
                    isRounded: true,
                    isCircle: true,
                    isCenter: true,
                    fit: BoxFit.cover,
                    disablePreview: false,
                  ),
                ),

                // Online indicator
                if (isOnlineIndicatorVisible)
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
                  AppSkeletonizerWidget(
                    isLoading: isLoading,
                    child: AppTextWidget(
                      username ?? context.localization.username,
                      fontWeight: FontWeight.w800,
                      maxLines: 1,
                    ),
                  ),

                  // Reviews
                  if (!(aggregateRating == null || aggregateRating == 0))
                    Row(
                      children: [
                        // Ratings star icon
                        AppSkeletonizerWidget(
                          isLoading: isLoading,
                          child: AppIconWidget(
                            iconData: Icons.star_rounded,
                            color: AppColors.yellow03,
                          ),
                        ),

                        // Space
                        const Gap(
                          AppDimensions.marginOrPadding04,
                        ),

                        // Ratings number
                        AppSkeletonizerWidget(
                          isLoading: isLoading,
                          child: AppTextWidget(
                            '${aggregateRating?.toStringAsFixed(
                                  0,
                                ) ?? 0}',
                            fontWeight: FontWeight.w800,
                            children: [
                              AppTextWidget(
                                ' (${reviews?.length ?? 0})',
                              ),
                            ],
                          ),
                        ),

                        // Space
                        const Gap(
                          AppDimensions.marginOrPadding04,
                        ),

                        // Posted ads count
                        if (isPostedAdsCountVisible)
                          Expanded(
                            child: AppSkeletonizerWidget(
                              isLoading: isLoading,
                              child: AppTextWidget(
                                '$postedAdCount ${context.localization.classifiedAdsCount}',
                                textColor: AppColors.gray10,
                                maxLines: 1,
                              ),
                            ),
                          ),
                      ],
                    ).addMargin(
                      top: AppDimensions.marginOrPadding10,
                    ),
                ],
              ),
            ),

            // Complaint
            if (isComplaintVisible)
              AppSkeletonizerWidget(
                isLoading: isLoading,
                isIgnore: true,
                child: AppIconButtonWidget(
                  iconData: Icons.flag_outlined,
                  width: AppDimensions.width40,
                  height: AppDimensions.height40,
                  color: context.theme.colorScheme.onSurface,
                  isCircular: true,
                  isWithBorder: true,
                  onTap: () async {
                    final controller = ref.read(
                      usersInfoControllerProvider.notifier,
                    );
                    await controller.showComplaint(
                      onStart: () async {
                        await context.showAlertDialog(
                          dialogTypeEnum: DialogTypeEnum.neutral,
                          onClose: () {},
                          content: ComplaintsView(
                            target: ComplaintTargetTypeEnum.user,
                            complaintAboutUserIdValue: id,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

            // Complaint space
            if (isComplaintVisible)
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

            if (isGoToUserProfileVisible)
              AppSkeletonizerWidget(
                isLoading: isLoading,
                isIgnore: true,
                child: AppIconWidget(
                  iconData: Icons.arrow_forward_ios,
                  color: context.theme.colorScheme.onSurface,
                ),
              ),

            // Follow
            if (isFollowVisible)
              AppSkeletonizerWidget(
                isLoading: isLoading,
                isIgnore: true,
                child: UserInfoFollowButtonWidget(
                  userInfo: userInfo,
                  currentUserId: currentUserId ?? -1,
                  onUserFollowToggled: onUserFollowToggled,
                ),
              ),
          ],
        ),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding14,
        // ),

        // Bio
        if (isBioVisible)
          AppSkeletonizerWidget(
            isLoading: isLoading,
            child:
                AppTextWidget(
                  bio ?? context.localization.bio,
                ).addMargin(
                  top: AppDimensions.marginOrPadding10,
                ),
          ),

        // Member since
        if (isMemberSinceVisible)
          AppSkeletonizerWidget(
            isLoading: isLoading,
            child:
                AppTextWidget(
                  '${context.localization.memberSince} $memberSince',
                  textColor: AppColors.gray10,
                  prefix: AppIconWidget(
                    iconData: Icons.event,
                    size: AppDimensions.iconSize20,
                    color: AppColors.gray05,
                  ),
                ).addMargin(
                  top: AppDimensions.marginOrPadding10,
                ),
          ),

        // Last seen at
        if (isLastSeenAtVisible)
          AppSkeletonizerWidget(
            isLoading: isLoading,
            child:
                AppTextWidget(
                  '${context.localization.lastSeenSince} $lastSeenSince',
                  textColor: AppColors.gray10,
                  prefix: AppIconWidget(
                    iconData: Icons.history,
                    size: AppDimensions.iconSize20,
                    color: AppColors.gray05,
                  ),
                ).addMargin(
                  top: AppDimensions.marginOrPadding10,
                ),
          ),

        // Address
        if (isAddressVisible)
          AppSkeletonizerWidget(
            isLoading: isLoading,
            child:
                AppTextWidget(
                  address ?? context.localization.address,
                  textColor: AppColors.gray10,
                  prefix: AppIconWidget(
                    iconData: Icons.location_on_outlined,
                    size: AppDimensions.iconSize20,
                    color: AppColors.gray05,
                  ),
                ).addMargin(
                  top: AppDimensions.marginOrPadding10,
                ),
          ),
      ],
    );

    return AppRippleWidget(
      highlightColor: AppColors.gray03.applyOpacity(
        value: AppConstants.opacity_02,
      ),
      onTap: () {
        final controller = ref.read(
          usersInfoControllerProvider.notifier,
        );
        controller.toUserDetails(
          userId: id ?? -1,
        );
      },
      child: !isWithBorder
          ? content
          : AppContainerWidget(
              color: AppColors.transparent,
              padding: EdgeInsetsDirectional.all(
                AppDimensions.marginOrPadding16,
              ),
              border: Border.all(
                width: AppDimensions.borderWidth,
                color: AppColors.gray03,
              ),
              child: content,
            ),
    );
  }
}
