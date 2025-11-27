import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/app_dimensions.dart';
import 'providers/categories_controller_provider.dart';
import 'providers/category_widget_index_provider.dart';
import 'widgets/category_widget.dart';

class CategoriesContent extends ConsumerWidget {
  const CategoriesContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      categoriesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          viewModels.length,
          (
            int index,
          ) =>
              ProviderScope(
            overrides: [
              categoryWidgetViewModelProvider.overrideWithValue(
                viewModels[index],
              ),
            ],
            child: const CategoryWidget().addMargin(
              start: index == 0 ? AppDimensions.zero : AppDimensions.marginOrPadding10,
            ),
          ),
        ),
      ),
    );
  }
}