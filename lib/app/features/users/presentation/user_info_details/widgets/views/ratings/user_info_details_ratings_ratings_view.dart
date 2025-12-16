import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/user_info_details_ratings_filter_enum.dart';
import '../../../providers/user_info_details_controller_provider.dart';
import '../../user_info_details_ratings_filter_chip_widget.dart';
import '../../user_info_details_ratings_rating_widget.dart';

class UserInfoDetailsRatingsRatingsView extends ConsumerWidget {
  const UserInfoDetailsRatingsRatingsView({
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

    final selectedRatingFilter = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.selectedRatingFilter,
      ),
    );

    final reviews = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.user.reviews,
      ),
    );

    final usersReviews = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.user.usersReviews,
      ),
    );

    final reviewsWithComments = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.user.reviewsWithComments,
      ),
    );

    return Column(
      children: [
        // Ratings filters
        if (!isLoadingUser)
          AppContainerWidget(
            width: double.infinity,
            padding: EdgeInsetsDirectional.zero,
            borderRadius: AppDimensions.zero,
            child: Wrap(
              spacing: AppDimensions.marginOrPadding10,
              runSpacing: AppDimensions.marginOrPadding10,
              children: [
                for (final filter in UserInfoDetailsRatingsFilterEnum.values)
                  IntrinsicWidth(
                    child: UserInfoDetailsRatingsFilterChipWidget(
                      filter: filter,
                    ),
                  ),
              ],
            ),
          ),

        // Space
        if (!isLoadingUser)
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

        // Ratings list
        ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            // All
            ...?() {
              if (selectedRatingFilter == UserInfoDetailsRatingsFilterEnum.all &&
                  reviews.isNotNullOrEmpty) {
                return [
                  for (final review in reviews!) ...[
                    UserInfoDetailsRatingsRatingWidget(
                      review: review,
                    ),

                    // Divider
                    const AppDividerWidget(
                      color: AppColors.gray03,
                      height: AppDimensions.marginOrPadding40,
                    ),
                  ],
                ]..removeLast();
              }

              // Members only
              if (selectedRatingFilter == UserInfoDetailsRatingsFilterEnum.members &&
                  usersReviews.isNotNullOrEmpty) {
                return [
                  for (final review in usersReviews!) ...[
                    UserInfoDetailsRatingsRatingWidget(
                      review: review,
                    ),

                    // Divider
                    const AppDividerWidget(
                      color: AppColors.gray03,
                      height: AppDimensions.marginOrPadding40,
                    ),
                  ],
                ]..removeLast();
              }

              // Any with comment
              if (selectedRatingFilter == UserInfoDetailsRatingsFilterEnum.ratingWithComment &&
                  reviewsWithComments.isNotNullOrEmpty) {
                return [
                  for (final review in reviewsWithComments!) ...[
                    UserInfoDetailsRatingsRatingWidget(
                      review: review,
                    ),

                    // Divider
                    const AppDividerWidget(
                      color: AppColors.gray03,
                      height: AppDimensions.marginOrPadding40,
                    ),
                  ],
                ]..removeLast();
              }
            }(),
          ],
        ),
      ],
    );
  }
}