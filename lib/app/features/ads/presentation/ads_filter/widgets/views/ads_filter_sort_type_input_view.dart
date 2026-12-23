import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_sort_type_enum.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../ads_search/extensions/ads_filter_data_chips_extension.dart';
import '../../providers/ads_filter_controller_provider.dart';
import '../ads_filter_choice_chip_widget.dart';

/// Sort order as a wrap of choice chips.
class AdsFilterSortTypeInputView extends ConsumerWidget {
  const AdsFilterSortTypeInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedAdSortTypeFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedAdSortTypeFilter,
      ),
    );

    final values = AdsSortTypeEnum.values.toList()
      ..remove(AdsSortTypeEnum.saveLatest)
      ..remove(AdsSortTypeEnum.saveOldest);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final value in values)
          AdsFilterChoiceChipWidget(
            label: adsSortTypeTitle(context.localization, value),
            selected: value == selectedAdSortTypeFilter,
            onTap: () => ref.read(adsFilterControllerProvider.notifier).updateSelectedAdSortTypeFilter(adSortType: value),
          ),
      ],
    );
  }
}
