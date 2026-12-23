import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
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

    if (selectedCategoryFilter.hierarchyRank == 0 || !selectedCategoryFilter.specs.isNotNullOrEmpty) {
      return const SizedBox.shrink();
    }

    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
      ),
      child: Column(
        spacing: 10,
        children: [
          for (final spec in selectedCategoryFilter.specs!)
            AdsFilterCategorySpecWidget(
              spec: spec,
            ),
        ],
      ),
    );
  }
}
