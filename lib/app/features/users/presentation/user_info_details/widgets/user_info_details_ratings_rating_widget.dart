import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info_review.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/user_info_details_controller_provider.dart';

class UserInfoDetailsRatingsRatingWidget extends ConsumerWidget {
  final UserInfoReview review;

  const UserInfoDetailsRatingsRatingWidget({
    super.key,
    required this.review,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingUser = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.isLoadingUser,
      ),
    );

    final isAutomaticReview = review.user == null;

    final appAssets = ref.read(
      appAssetsProvider,
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingUser,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rating
          Row(
            children: [
              // Tarboosh logo (automatic review)
              if (isAutomaticReview)
                AppImageWidget(
                  path: appAssets.logoColored,
                  width: AppDimensions.width30,
                  height: AppDimensions.height30,
                ).addMargin(
                  end: AppDimensions.marginOrPadding10,
                ),

              // Username or tarboosh (automatic review)
              AppTextWidget(
                isAutomaticReview
                    ? context.localization.appName
                    : review.user?.username ?? context.localization.user,
                fontWeight: FontWeight.w800,
              ),

              // Star icon
              AppIconWidget(
                iconData: Icons.star_rounded,
                color: AppColors.yellow03,
              ),

              // Rating
              AppTextWidget(
                '${review.rating}',
              ),

              // Spacer
              const Spacer(),

              // Time
              AppTextWidget(
                review.parsedCreatedAt ?? context.localization.dateTime,
                fontSize: AppDimensions.fontSize14,
                textColor: AppColors.gray02,
              ),
            ],
          ),

          // Comment or automatic review text
          if (isAutomaticReview || review.text != null)
            AppTextWidget(
              isAutomaticReview ? context.localization.automaticReview : review.text!,
            ).addMargin(
              top: AppDimensions.marginOrPadding10,
            ),
        ],
      ),
    );
  }
}