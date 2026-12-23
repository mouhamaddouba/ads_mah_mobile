import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/ads_filter_selected_ad_min_price_filter_hook.dart';
import '../../providers/ads_filter_controller_provider.dart';
import '../ads_filter_price_field_widget.dart';

class AdsFilterAdMinPriceInputView extends HookConsumerWidget {
  const AdsFilterAdMinPriceInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedAdMinPriceFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedAdMinPriceFilter,
      ),
    );

    final isSelectedAdMinPriceFilterValid = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.isSelectedAdMinPriceFilterValid,
      ),
    );

    final selectedAdMinPriceFilterTextEditingController = useAdsFilterSelectedAdMinPriceFilter(
      ref: ref,
      initialText: selectedAdMinPriceFilter,
    );

    final isSelectedAdMinPriceFilterEmpty = selectedAdMinPriceFilterTextEditingController.text.isEmpty;

    return AdsFilterPriceFieldWidget(
      controller: selectedAdMinPriceFilterTextEditingController,
      caption: context.localization.minimumPrice,
      error: isSelectedAdMinPriceFilterEmpty || isSelectedAdMinPriceFilterValid ? null : context.localization.invalidPrice,
    );
  }
}
