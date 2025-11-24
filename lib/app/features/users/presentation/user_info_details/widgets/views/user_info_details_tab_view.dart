import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/user_info_details_tab_view_selected_view_provider.dart';
import 'user_info_details_tab_view_tab_bar_view.dart';

class UserInfoDetailsTabView extends ConsumerWidget {
  const UserInfoDetailsTabView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final userInfoDetailsTabViewSelectedView = ref.watch(
      userInfoDetailsTabViewSelectedViewProvider,
    );

    return Column(
      children: [
        // Tab bar
        const UserInfoDetailsTabViewTabBarView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // View
        userInfoDetailsTabViewSelectedView,
      ],
    );
  }
}