import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/user_info_details_tab_bar_item_enum.dart';
import '../users_info/widgets/user_info_widget.dart';
import 'providers/user_info_details_controller_provider.dart';

class UserInfoDetailsContent extends HookConsumerWidget {
  const UserInfoDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final tabBarItems = {
      UserInfoDetailsTabBarItemEnum.item01.key: AppTabBarItem(
        text: 'published ads (x)',
      ),
      UserInfoDetailsTabBarItemEnum.item02.key: AppTabBarItem(
        text: 'reviews (x)',
      ),
    };

    final selectedTabBarItemState = useState<String>(
      UserInfoDetailsTabBarItemEnum.values.first.key,
    );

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
            AppTabBarWidget(
              selectedKey: selectedTabBarItemState.value,
              onTap: (
                String key,
              ) {
                selectedTabBarItemState.value = key;
              },
              items: tabBarItems,
              isBottomIndicator: true,
              bottomIndicatorThickness: AppDimensions.thickness02,
              selectedItemColor: context.theme.primaryColor,
              unselectedItemColor: context.theme.primaryColor.applyOpacity(
                value: 0.25,
              ),
            ),

            //
          ],
        ),
      ),
    );
  }
}