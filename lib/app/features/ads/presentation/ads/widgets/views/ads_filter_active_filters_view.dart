import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_animated_wrap.dart';
import '../../../ads_search/values/search_texts.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/ads_filter_data.dart';
import '../../../ads_search/extensions/ads_filter_data_chips_extension.dart';
import '../../../ads_search/providers/ads_search_controller_provider.dart';
import '../../../ads_search/widgets/ads_search_filter_sheet.dart';
import '../ads_filter_active_filter_chip_widget.dart';

/// The filters in effect as removable chips. Removing one searches again at once; chips pop in
/// and fold away as the filters change.
class AdsFilterActiveFiltersView extends ConsumerWidget {
  const AdsFilterActiveFiltersView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final texts = SearchTexts.of(context);
    final data = ref.watch(adsSearchControllerProvider.select((value) => value.adsFilterData));
    final chips = data.isLoadingCategories ? <AdsFilterChipItem>[] : data.activeChips(context.localization);

    void apply(AdsFilterData Function(AdsFilterData data) change) {
      final controller = ref.read(adsSearchControllerProvider.notifier);
      controller.updateAdsFilterData(data: change(ref.read(adsSearchControllerProvider).adsFilterData));
      controller.getAllFilteredAds(
        onSuccess: (String message) async {},
        onFailure: (String message, DialogTypeEnum dialogTypeEnum) async {},
      );
    }

    return AppAnimatedWrap(
      children: [
        for (final chip in chips)
          AdsFilterActiveFilterChipWidget(
            key: ValueKey(chip.key),
            activeFilter: chip.label,
            onTap: () => showAdsSearchFilterSheet(context: context, ref: ref),
            onRemove: () => apply(chip.remove),
          ),
        if (chips.length > 1)
          AdsFilterActiveFilterChipWidget(
            key: const ValueKey('clear-all'),
            activeFilter: texts.resetAll,
            isClearAll: true,
            onTap: () => apply((d) {
              var next = d;
              for (final chip in chips) {
                next = chip.remove(next);
              }
              return next;
            }),
          ),
      ],
    );
  }
}
