import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../ads_filter/ads_filter_view.dart';
import '../../providers/ads_search_controller_provider.dart';

class AdsSearchAdsFilterView extends ConsumerWidget {
  const AdsSearchAdsFilterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final adsFilterData = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsFilterData,
      ),
    );

    return AdsFilterView(
      adsFilterData: adsFilterData,
    );
  }
}