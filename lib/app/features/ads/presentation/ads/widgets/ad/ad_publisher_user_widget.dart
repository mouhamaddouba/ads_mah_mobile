import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_widget_view_model_provider.dart';

class AdPublisherUserWidget extends ConsumerWidget {
  const AdPublisherUserWidget({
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

    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final user = viewModel.data.user;
    final userProfilePictureUri = user?.profilePictureUri;
    final username = user?.username;
    final aggregateRating = user?.aggregateRating;
    final reviewsCount = user?.reviews?.length;

    return Row(
      children: [
        // Avatar
        AppImageWidget(
          path: userProfilePictureUri ?? appAssets.user,
          width: AppDimensions.width30,
          height: AppDimensions.height30,
          radius: AppDimensions.radius30,
          backgroundColor: userProfilePictureUri != null ? null : AppColors.gray10,
          isPadding: userProfilePictureUri == null,
          paddingValue:
              userProfilePictureUri != null ? AppDimensions.zero : AppDimensions.marginOrPadding06,
          fit: BoxFit.cover,
          isRounded: true,
          isCircle: true,
          isCenter: true,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Username
        AppTextWidget(
          username ?? '',
          isFlexible: true,
          maxLines: 1,
        ),

        // Rating
        if (reviewsCount != null && reviewsCount > 0)
          ...() {
            // Space
            return [
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Rating
              AppIconWidget(
                iconData: Icons.star_rounded,
                color: AppColors.yellow03,
              ),

              // Ratings number
              AppTextWidget(
                '${aggregateRating?.toStringAsFixed(
                      0,
                    ) ?? 0}',
                fontWeight: FontWeight.w800,
                children: [
                  AppTextWidget(
                    ' (${reviewsCount ?? 0})',
                  ),
                ],
              ),
            ];
          }(),
      ],
    );
  }
}