import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../categories/core/values/enums/category_spec_type_enum.dart';
import '../../core/values/enums/ads_filter_options_type_enum.dart';
import 'providers/ads_filter_controller_provider.dart';
import 'widgets/views/ads_filter_all_filter_options_view.dart';
import 'widgets/views/ads_filter_category_options_view.dart';
import 'widgets/views/ads_filter_multiple_category_spec_options_view.dart';
import 'widgets/views/ads_filter_quantitative_category_spec_options_view.dart';
import 'widgets/views/ads_filter_selectable_category_spec_options_view.dart';

class AdsFilterContent extends ConsumerWidget {
  const AdsFilterContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingCategories = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.isLoadingCategories,
      ),
    );

    final selectedCategoryFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.selectedCategoryFilter,
      ),
    );

    final selectedCategorySpecFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.selectedCategorySpecFilter,
      ),
    );

    final currentFilterOptions = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.currentFilterOptions,
      ),
    );

    final categories = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.categories,
      ),
    );

    final rootCategories = categories.where(
      (
        Category category,
      ) {
        return category.hierarchyRank == 1;
      },
    ).toList();

    final isAtRootCategories = selectedCategoryFilter.hierarchyRank == 0;

    // Loading
    if (isLoadingCategories) {
      return const AppProgressWidget();
    }

    // All options
    if (currentFilterOptions == AdsFilterOptionsTypeEnum.root) {
      return const AdsFilterAllFilterOptionsView();
    }

    // Category
    if (currentFilterOptions == AdsFilterOptionsTypeEnum.category) {
      if (isAtRootCategories) {
        return AdsFilterCategoryOptionsView(
          categories: rootCategories,
        );
      }

      return AdsFilterCategoryOptionsView(
        categories: selectedCategoryFilter.children,
      );
    }

    // Category spec
    if (currentFilterOptions == AdsFilterOptionsTypeEnum.categorySpec) {
      return switch (selectedCategorySpecFilter.type) {
        CategorySpecTypeEnum.selectable => AdsFilterSelectableCategorySpecOptionsView(
            spec: selectedCategorySpecFilter as SelectableCategorySpec,
          ),
        CategorySpecTypeEnum.multiple => AdsFilterMultipleCategorySpecOptionsView(
            spec: selectedCategorySpecFilter as SelectableCategorySpec,
          ),
        CategorySpecTypeEnum.quantitative => AdsFilterQuantitativeCategorySpecOptionsView(
            spec: selectedCategorySpecFilter as QuantitativeCategorySpec,
          ),
      };
    }

    // Fallback
    return Placeholder();
  }
}