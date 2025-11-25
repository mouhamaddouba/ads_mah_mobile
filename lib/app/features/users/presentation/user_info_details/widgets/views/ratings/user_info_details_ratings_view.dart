import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'user_info_details_ratings_automatic_ratings_view.dart';
import 'user_info_details_ratings_members_ratings_view.dart';
import 'user_info_details_ratings_overall_view.dart';
import 'user_info_details_ratings_ratings_view.dart';

class UserInfoDetailsRatingsView extends StatelessWidget {
  const UserInfoDetailsRatingsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Overall
        const UserInfoDetailsRatingsOverallView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Ratings are published after tip
        AppTextWidget(
          context.localization.ratingsArePublishedAfter,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Members ratings
        const UserInfoDetailsRatingsMembersRatingsView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding04,
        ),

        // Automatic ratings
        const UserInfoDetailsRatingsAutomaticRatingsView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // What do automatic reviews mean
        AppContainerWidget(
          padding: EdgeInsetsDirectional.zero,
          child: Row(
            children: [
              AppTextWidget(
                context.localization.whatDoAutomaticRatingsMean,
                isCenterVertical: true,
                textColor: AppColors.gray10,
                withBackground: true,
                isChip: true,
                backgroundHorizontalPadding: AppDimensions.zero,
                backgroundVerticalPadding: AppDimensions.zero,
                onWidgetTap: () {},
              ),
            ],
          ),
        ),

        // Divider
        const AppDividerWidget(
          color: AppColors.gray03,
          height: AppDimensions.marginOrPadding40,
        ),

        // Ratings filters and list
        const UserInfoDetailsRatingsRatingsView(),
      ],
    );
  }
}