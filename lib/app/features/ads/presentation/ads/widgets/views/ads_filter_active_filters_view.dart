import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ads_filter_active_filter_chip_widget.dart';

class AdsFilterActiveFiltersView extends ConsumerWidget {
  const AdsFilterActiveFiltersView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final activeFilters = ref.watch(
      adsControllerProvider.select(
        (value) => value.activeFilters,
      ),
    );

    return Wrap(
      spacing: AppDimensions.marginOrPadding10,
      runSpacing: AppDimensions.marginOrPadding10,
      children: activeFilters.isNotNullOrEmpty
          ? activeFilters!.map(
              (
                String activeFilter,
              ) {
                return AdsFilterActiveFilterChipWidget(
                  activeFilter: activeFilter,
                );
              },
            ).toList()
          : [],
    );
  }
}