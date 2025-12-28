import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/users/core/values/constants/users_constants.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UserInfoDetailsRatingsOverallView extends ConsumerWidget {
  const UserInfoDetailsRatingsOverallView({
    super.key,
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

    final aggregateRating = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.user.aggregateRating,
      ),
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingUser,
      child: Row(
        children: [
          // Star icon
          AppIconWidget(
            iconData: Icons.star_rounded,
            size: AppDimensions.iconSize50,
            color: AppColors.yellow03,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Ratings number
          AppTextWidget(
            textDirection: TextDirection.ltr,
            '${aggregateRating?.toStringAsFixed(
                  0,
                ) ?? 0}',
            fontSize: AppDimensions.fontSize32,
            fontWeight: FontWeight.w800,
            children: [
              AppTextWidget(
                ' /${UsersConstants.maxRatingStars}',
                fontSize: AppDimensions.fontSize20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}