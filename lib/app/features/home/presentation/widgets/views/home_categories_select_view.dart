import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/presentation/categories_select/categories_select_view.dart';
import 'package:ads_mah_mobile/app/features/dashboard/core/enum/dashboard_page_enum.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/home_controller_provider.dart';

class HomeCategoriesSelectView extends ConsumerWidget {
  const HomeCategoriesSelectView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final categoryTypes = ref.watch(
      homeControllerProvider.select(
        (value) => value.categoryTypes,
      ),
    );
    final categories = ref.watch(
      homeControllerProvider.select(
        (value) => value.categories,
      ),
    );

    if (categoryTypes.isEmpty) {
      return SizedBox.shrink();
    }

    return CategoriesSelectView(
      categoryTypeId: categoryTypes.first.id,
      isTabMode: false,
      isMultiple: false,
      onSelect: (
        List<Category> categoriesSelect,
      ) {
        final controller = ref.read(
          dashboardControllerProvider.notifier,
        );
        controller.updateSelectedPageKey(
          value: DashboardPageEnum.products.key,
        );
      },
      onDataReady: (
        List<Category> categories,
      ) {
        final controller = ref.read(
          homeControllerProvider.notifier,
        );
        controller.updateCategories(
          value: categories,
        );
      },
    );
  }
}
