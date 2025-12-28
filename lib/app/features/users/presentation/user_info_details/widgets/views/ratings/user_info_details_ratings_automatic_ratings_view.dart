import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/user_info_details_controller_provider.dart';

class UserInfoDetailsRatingsAutomaticRatingsView extends ConsumerWidget {
  const UserInfoDetailsRatingsAutomaticRatingsView({
    super.key,
  });

  @override
  Widget build(BuildContext context,
      WidgetRef ref,) {
    final isLoadingUser = ref.watch(
      userInfoDetailsControllerProvider.select(
            (value) => value.isLoadingUser,
      ),
    );

    final automaticReviewsCount = ref.watch(
      userInfoDetailsControllerProvider.select(
            (value) => value.user.automaticReviews?.length,
      ),
    );

    final automaticReviewsAverage = ref.watch(
      userInfoDetailsControllerProvider.select(
            (value) => value.user.automaticReviewsAverage,
      ),
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingUser,
      child: Row(
        children: [
          // Title
          AppTextWidget(
            context.localization.automaticRatings,
            fontSize: AppDimensions.fontSize18,
            children: [
              // Count
              AppTextWidget(
                ' (${automaticReviewsCount ?? 0})',
                fontSize: AppDimensions.fontSize18,
              ),
            ],
          ),

          // Spacer
          const Spacer(),

          // Star icon
          AppIconWidget(
            iconData: Icons.star_rounded,
            color: AppColors.yellow03,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Ratings number
          AppTextWidget(
            '${automaticReviewsAverage?.toStringAsFixed(
              0,
            ) ?? 0}',
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w800,
          ),
        ],
      ),
    );
  }
}