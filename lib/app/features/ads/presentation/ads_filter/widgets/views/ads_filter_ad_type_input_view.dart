import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_segmented_control.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_type_enum.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_filter_controller_provider.dart';

/// Supply or demand, as a segmented control with a liquid thumb.
class AdsFilterAdTypeInputView extends ConsumerWidget {
  const AdsFilterAdTypeInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedAdTypeFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedAdTypeFilter,
      ),
    );

    return AppSegmentedControl(
      selectedIndex: AdTypeEnum.values.indexOf(selectedAdTypeFilter),
      segments: [
        for (final type in AdTypeEnum.values)
          AppSegment(
            label: switch (type) {
              AdTypeEnum.supply => context.localization.supply,
              AdTypeEnum.demand => context.localization.demand,
            },
            icon: switch (type) {
              AdTypeEnum.supply => Icons.storefront_outlined,
              AdTypeEnum.demand => Icons.search_rounded,
            },
          ),
      ],
      onChanged: (index) {
        ref.read(adsFilterControllerProvider.notifier).updateSelectedAdTypesFilter(
              adType: AdTypeEnum.values[index],
            );
      },
    );
  }
}
