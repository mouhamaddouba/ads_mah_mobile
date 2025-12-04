import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_selectable_options_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ads_sort_type_enum.dart';
import '../../providers/ads_filter_controller_provider.dart';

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
        (value) => value.selectedAdSortTypeFilter,
      ),
    );

    return AppCustomSelectableOptionsWidget<AdsSortTypeEnum>(
      values: AdsSortTypeEnum.values.toSet()
        ..remove(
          AdsSortTypeEnum.saveLatest,
        )
        ..remove(
          AdsSortTypeEnum.saveOldest,
        ),
      selectedValues: {
        selectedAdSortTypeFilter,
      },
      valueTitles: [
        context.localization.popular,
        context.localization.latest,
        context.localization.oldest,
        context.localization.priceAscending,
        context.localization.priceDescending,
      ],
      onChanged: (
        AdsSortTypeEnum value,
      ) {
        final controller = ref.read(
          adsFilterControllerProvider.notifier,
        );
        controller.updateSelectedAdSortTypeFilter(
          adSortType: value,
        );
      },
    );
  }
}