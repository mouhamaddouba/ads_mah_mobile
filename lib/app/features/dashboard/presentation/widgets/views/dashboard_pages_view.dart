import 'package:ads_mah_mobile/app/global_widgets/riverpod/app_async_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/dashboard_controller_provider.dart';
import '../../providers/dashboard_pages_provider.dart';

class DashboardPagesView extends ConsumerWidget {
  const DashboardPagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemsAsyncValue = ref.watch(
      dashboardPagesProvider(
        context,
      ),
    );

    return AppAsyncValueWidget<Map<String, Widget>>(
      value: itemsAsyncValue,
      data: (
        Map<String, Widget> items,
      ) {
        return Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final selectedPageKey = ref
                .watch(
                  dashboardControllerProvider,
                )
                .selectedPageKey;

            return items[selectedPageKey]!;
          },
        );
      },
    );
  }
}
