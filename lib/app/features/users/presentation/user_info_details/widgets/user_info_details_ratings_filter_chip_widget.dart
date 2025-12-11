import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/user_info_details_ratings_filter_enum.dart';

class UserInfoDetailsRatingsFilterChipWidget extends ConsumerWidget {
  final UserInfoDetailsRatingsFilterEnum filter;

  const UserInfoDetailsRatingsFilterChipWidget({
    super.key,
    required this.filter,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final reviewsCount = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) {
          return switch (filter) {
            UserInfoDetailsRatingsFilterEnum.all => value.user.reviews?.length,
            UserInfoDetailsRatingsFilterEnum.members => value.user.usersReviews?.length,
            UserInfoDetailsRatingsFilterEnum.ratingWithComment => value.user.reviewsWithComments?.length,
          };
        },
      ),
    );

    final isSelected = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.selectedRatingFilter == filter,
      ),
    );

    final filterName = switch (filter) {
      UserInfoDetailsRatingsFilterEnum.all => context.localization.all,
      UserInfoDetailsRatingsFilterEnum.members => context.localization.membersRatings,
      UserInfoDetailsRatingsFilterEnum.ratingWithComment => context.localization.ratingWithComment,
    };

    return AppButtonWidget(
      text: '$filterName (${reviewsCount ?? 0})',
      fontSize: AppDimensions.fontSize14,
      isGradient: false,
      height: AppDimensions.height40,
      radius: AppDimensions.radius06,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding06,
      ),
      isBordered: !isSelected,
      borderColor: context.theme.colorScheme.onSurface,
      textColor: isSelected ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.onSurface,
      color: isSelected ? context.theme.primaryColor : context.theme.colorScheme.surface,
      onPressed: () {
        final controller = ref.read(
          userInfoDetailsControllerProvider.notifier,
        );
        controller.updateSelectedRatingFilter(
          filter: filter,
        );
      },
    );
  }
}