import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../categories/domain/entities/category.dart';
import 'providers/categories_select_controller_provider.dart';
import 'widgets/views/categories_select_list_view.dart';
import 'widgets/views/categories_select_tab_view.dart';

class CategoriesSelectContent extends ConsumerWidget {
  final void Function(
    List<Category> categories,
  )? onDataReady;

  final void Function(
    List<Category> categories,
  )? onSelect;

  const CategoriesSelectContent({
    super.key,
    required this.onDataReady,
    required this.onSelect,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isTabMode = ref.watch(
      categoriesSelectControllerProvider.select(
        (value) => value.isTabMode,
      ),
    );

    if (isTabMode == true) {
      return CategoriesSelectTabView(
        onDataReady: onDataReady,
        onSelect: onSelect,
      );
    }
    if (isTabMode == false) {
      return CategoriesSelectListView(
        onDataReady: onDataReady,
        onSelect: onSelect,
      );
    }

    return SizedBox.shrink();
  }
}