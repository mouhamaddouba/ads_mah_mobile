import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../users_info/widgets/user_info_widget.dart';
import 'providers/user_info_details_controller_provider.dart';
import 'widgets/views/user_info_details_tab_view.dart';

class UserInfoDetailsContent extends ConsumerWidget {
  const UserInfoDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingUserAndCurrentUser = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.isLoadingUser && value.isLoadingCurrentUser,
      ),
    );

    final currentUser = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.currentUser,
      ),
    );

    final user = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.user,
      ),
    );

    final isCurrentUserDetails = user.id == currentUser.id;

    return AppSkeletonizerWidget(
      isLoading: isLoadingUserAndCurrentUser,
      child: AppContainerWidget(
        padding: const EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding16,
        ),
        child: ListView(
          children: [
            // User
            UserInfoWidget(
              isCurrentUser: isCurrentUserDetails,
              userInfo: user,
              currentUserId: currentUser.id,
              isWithComplaint: true,
              isWithFollow: true,
              isWithGoToUserProfile: false,
              isWithPostedAdCount: false,
              isWithBio: true,
              isWithLastSeenAtForced: true,
              isWithMemberSince: true,
              isWithAddress: true,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding24,
            ),

            // Tab view
            const UserInfoDetailsTabView(),
          ],
        ),
      ),
    );
  }
}