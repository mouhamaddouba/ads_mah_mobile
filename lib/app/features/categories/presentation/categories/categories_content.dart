import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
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
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      clipBehavior: Clip.none,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
            child: AppSettleIn(
              index: index,
              offsetX: 24,
              offsetY: 0,
              child: const CategoryWidget(),
            ).addMargin(
              start: index == 0 ? AppDimensions.zero : AppDimensions.marginOrPadding04,
            ),
          ),
        ),
      ),
    );
  }
}