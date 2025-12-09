import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/enum/dashboard_options_type_enum.dart';
import '../../providers/dashboard_controller_provider.dart';
import 'dashboard_category_drawer_view.dart';
import 'dashboard_items_drawer_list_view.dart';

class DashboardDrawerView extends ConsumerWidget {
  const DashboardDrawerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final isDrawerExpanded = ref
    //     .watch(
    //       dashboardControllerProvider,
    //     )
    //     .isDrawerExpanded;

    final currentOptions = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.currentOptions,
      ),
    );

    return Drawer(
      elevation: 0,
      // width: isDrawerExpanded ? null : AppDimensions.drawerWidthNormal,
      backgroundColor: context.theme.colorScheme.surface,
      child: () {
        if (currentOptions == DashboardOptionsTypeEnum.root) {
          return const DashboardItemsDrawerListView();
        }

        if (currentOptions == DashboardOptionsTypeEnum.category) {
          return const DashboardCategoryDrawerView();
        }
      }(),

      // Row(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   children: [
      //     // Items
      //     const Expanded(
      //       child: DashboardItemsDrawerListView(),
      //     ),
      //
      //     isFullScreenEnabled
      //     Align(
      //       alignment: AlignmentDirectional.center,
      //       child: DashboardToggleDrawerView(
      //         isDrawerExpanded: isDrawerExpanded,
      //         onArrowTap: () {
      //           final controller = ref.read(
      //             dashboardControllerProvider.notifier,
      //           );
      //           controller.isFullScreenEnabledDrawer();
      //         },
      //       ),
      //     ),
      //   ],
      // ),
    );
  }
}