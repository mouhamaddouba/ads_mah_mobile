import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/app_dimensions.dart';
import '../../providers/dashboard_controller_provider.dart';
import 'dashboard_items_drawer_list_view.dart';
import 'dashboard_toggle_drawer_view.dart';

class DashboardDrawerView extends ConsumerWidget {
  const DashboardDrawerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDrawerExpanded = ref
        .watch(
          dashboardControllerProvider,
        )
        .isDrawerExpanded;

    return Drawer(
      elevation: 0,
      width: isDrawerExpanded ? null : AppDimensions.drawerWidthNormal,
      backgroundColor: AppColors.transparent,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Items
          const Expanded(
            child: DashboardItemsDrawerListView(),
          ),

          // isFullScreenEnabled
          Align(
            alignment: AlignmentDirectional.center,
            child: DashboardToggleDrawerView(
              isDrawerExpanded: isDrawerExpanded,
              onArrowTap: () {
                final controller = ref.read(
                  dashboardControllerProvider.notifier,
                );
                controller.isFullScreenEnabledDrawer();
              },
            ),
          ),
        ],
      ),
    );
  }
}
