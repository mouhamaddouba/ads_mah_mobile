import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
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
    final currentFilterOptions = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.currentFilterOptions,
      ),
    );
    final selectedCategoryId = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedCategoryFilter.id,
      ),
    );
    final isRoot = currentFilterOptions == AdsFilterOptionsTypeEnum.root;

    // Going deeper slides the new page in from the reading end; coming back slides it home
    return AnimatedSwitcher(
      duration: AppMotion.page,
      reverseDuration: AppMotion.medium,
      switchInCurve: AppMotion.emphasizedDecelerate,
      switchOutCurve: AppMotion.emphasizedAccelerate,
      transitionBuilder: (child, animation) {
        final incomingIsRoot = child.key == const ValueKey('root');
        final dir = Directionality.of(context) == TextDirection.rtl ? -1.0 : 1.0;
        final from = (incomingIsRoot ? -0.25 : 0.25) * dir;
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween(begin: Offset(from, 0), end: Offset.zero).animate(animation),
            child: child,
          ),
        );
      },
      child: KeyedSubtree(
        key: isRoot ? const ValueKey('root') : ValueKey('$currentFilterOptions-$selectedCategoryId'),
        child: _page(context, ref),
      ),
    );
  }

  Widget _page(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingCategories = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.isLoadingCategories,
      ),
    );

    final selectedCategoryFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedCategoryFilter,
      ),
    );

    final selectedCategorySpecFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedCategorySpecFilter,
      ),
    );

    final currentFilterOptions = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.currentFilterOptions,
      ),
    );

    final rootCategories = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.rootCategories,
      ),
    );

    final isAtRootCategories = selectedCategoryFilter.hierarchyRank == 0;

    // Loading
    if (isLoadingCategories) {
      return const Center(child: AppOrbitLoader(size: 32));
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
    return const SizedBox.shrink();
  }
}