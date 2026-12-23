import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/ads_filter_selected_ad_max_price_filter_hook.dart';
import '../../providers/ads_filter_controller_provider.dart';
import '../ads_filter_price_field_widget.dart';

class AdsFilterAdMaxPriceInputView extends HookConsumerWidget {
  const AdsFilterAdMaxPriceInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedAdMaxPriceFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedAdMaxPriceFilter,
      ),
    );

    final isSelectedAdMaxPriceFilterValid = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.isSelectedAdMaxPriceFilterValid,
      ),
    );

    final selectedAdMaxPriceFilterTextEditingController = useAdsFilterSelectedAdMaxPriceFilter(
      ref: ref,
      initialText: selectedAdMaxPriceFilter,
    );

    final isSelectedAdMaxPriceFilterEmpty = selectedAdMaxPriceFilterTextEditingController.text.isEmpty;

    return AdsFilterPriceFieldWidget(
      controller: selectedAdMaxPriceFilterTextEditingController,
      caption: context.localization.maximumPrice,
      error: isSelectedAdMaxPriceFilterEmpty || isSelectedAdMaxPriceFilterValid ? null : context.localization.invalidPrice,
    );
  }
}
