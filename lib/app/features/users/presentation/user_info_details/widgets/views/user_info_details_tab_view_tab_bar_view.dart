import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/user_info_details_tab_view_tab_bar_items_provider.dart';

class UserInfoDetailsTabViewTabBarView extends ConsumerWidget {
  const UserInfoDetailsTabViewTabBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemsAsyncValue = ref.watch(
      userInfoDetailsTabViewTabBarItemsProvider(
        context,
      ),
    );

    final tabViewSelectedTabKey = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.tabViewSelectedTabKey,
      ),
    );

    // return AppAsyncValueWidget<Map<String, AppTabBarItem>>(
    //   value: itemsAsyncValue,
    //   data: (
    //     Map<String, AppTabBarItem> data,
    //   ) {
    return AppTabBarWidget(
      selectedKey: tabViewSelectedTabKey,
      onTap: (
        String key,
      ) {
        final controller = ref.read(
          userInfoDetailsControllerProvider.notifier,
        );
        controller.updateTabViewSelectedTab(
          key: key,
        );
      },
      items: itemsAsyncValue,
      isBottomIndicator: true,
      bottomIndicatorThickness: AppDimensions.thickness02,
      selectedItemColor: context.theme.primaryColor,
      unselectedItemColor: context.theme.colorScheme.onSurface.applyOpacity(
        value: 0.5,
      ),
    );
    // },
    // );
  }
}