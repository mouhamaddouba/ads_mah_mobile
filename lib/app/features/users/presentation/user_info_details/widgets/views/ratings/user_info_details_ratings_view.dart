import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/user_info_details_controller_provider.dart';
import 'user_info_details_ratings_automatic_ratings_view.dart';
import 'user_info_details_ratings_members_ratings_view.dart';
import 'user_info_details_ratings_overall_view.dart';
import 'user_info_details_ratings_ratings_view.dart';

class UserInfoDetailsRatingsView extends ConsumerWidget {
  const UserInfoDetailsRatingsView({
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Aggregate rating
        const UserInfoDetailsRatingsOverallView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Ratings are published after tip
        AppSkeletonizerWidget(
          isLoading: isLoadingUser,
          child: AppTextWidget(
            context.localization.ratingsArePublishedAfter,
          ),
        ),

        // Space
        if (!isLoadingUser)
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
        if (!isLoadingUser)
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

        // What do automatic reviews mean tip
        // AppContainerWidget(
        // padding: EdgeInsetsDirectional.zero,
        // child: Row(
        //   children: [
        if (!isLoadingUser)
          IntrinsicWidth(
            child: AppTextWidget(
              context.localization.whatDoAutomaticRatingsMean,
              isCenterVertical: true,
              textColor: AppColors.gray10,
              withBackground: true,
              isChip: true,
              backgroundHorizontalPadding: AppDimensions.zero,
              backgroundVerticalPadding: AppDimensions.zero,
              onWidgetTap: () {
                context.showAlertDialog(
                  dialogTypeEnum: DialogTypeEnum.neutral,
                  onClose: () {},
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      AppTextWidget(
                        context.localization.whatDoAutomaticRatingsMean,
                        fontSize: AppDimensions.fontSize24,
                      ),

                      // Space
                      const Gap(AppDimensions.marginOrPadding24),

                      // Description
                      AppTextWidget(
                        context.localization
                            .automaticReviewsHelpWithBuildingBetterTrustBetweenUsersByLeavingAPositiveReviewForTheUserAfter15DaysOnceTheyHaveSubmittedAReviewForTheOtherPartyInATransactionEvenIfOnePartyDoesntLeaveAReviewInReturn,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        // ],
        // ),
        // ),

        // Divider
        if (!isLoadingUser)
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