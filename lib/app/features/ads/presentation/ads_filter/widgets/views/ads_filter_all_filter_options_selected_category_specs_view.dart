import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_filter_controller_provider.dart';
import '../ads_filter_category_spec_widget.dart';

class AdsFilterAllFilterOptionsSelectedCategorySpecsView extends ConsumerWidget {
  const AdsFilterAllFilterOptionsSelectedCategorySpecsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedCategoryFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedCategoryFilter,
      ),
    );

    if (selectedCategoryFilter.hierarchyRank == 0) {
      return const SizedBox.shrink();
    }

    return Column(
      spacing: AppDimensions.marginOrPadding10,
      children: [
        // Divider
        if (selectedCategoryFilter.specs.isNotNullOrEmpty)
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

        // Specs
        if (selectedCategoryFilter.specs.isNotNullOrEmpty)
          for (final spec in selectedCategoryFilter.specs!)
            AdsFilterCategorySpecWidget(
              spec: spec,
            ),
      ],
    );
  }
}