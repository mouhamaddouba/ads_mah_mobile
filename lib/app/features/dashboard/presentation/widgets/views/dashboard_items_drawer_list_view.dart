import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_drawer_items_list_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/riverpod/app_async_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/drawer_item.dart';
import '../drawer_item_widget.dart';

class DashboardItemsDrawerListView extends ConsumerWidget {
  const DashboardItemsDrawerListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemsAsyncValue = ref.watch(
      dashboardDrawerItemsListProvider(
        context,
      ),
    );

    return AppAsyncValueWidget<List<DrawerItem>>(
      value: itemsAsyncValue,
      data: (
        List<DrawerItem> data,
      ) {
        return Container(
          decoration: BoxDecoration(
            color: context.theme.colorScheme.primary,
            borderRadius: const BorderRadiusDirectional.only(
              topEnd: Radius.circular(
                AppDimensions.radius08,
              ),
              bottomEnd: Radius.circular(
                AppDimensions.radius08,
              ),
            ),
          ),
          child: ListView.separated(
            padding: const EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding16,
              top: AppDimensions.marginOrPadding60,
              end: AppDimensions.marginOrPadding16,
              bottom: AppDimensions.marginOrPadding16,
            ),
            scrollDirection: Axis.vertical,
            itemCount: data.length,
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
              return DrawerItemWidget(
                drawerItem: data[index],
              );
            },
            separatorBuilder: (
              BuildContext context,
              int index,
            ) {
              return const SizedBox(
                height: AppDimensions.marginOrPadding04,
              );
            },
          ),
        );
      },
    );
  }
}
