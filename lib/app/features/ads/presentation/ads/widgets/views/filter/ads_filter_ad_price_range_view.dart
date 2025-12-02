import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../ads_filter_header_widget.dart';
import 'ads_filter_ad_max_price_input_view.dart';
import 'ads_filter_ad_min_price_input_view.dart';

class AdsFilterAdPriceRangeView extends StatelessWidget {
  const AdsFilterAdPriceRangeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AdsFilterHeaderWidget(
          title: context.localization.price,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Min price
        const AdsFilterAdMinPriceInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Max price
        const AdsFilterAdMaxPriceInputView(),
      ],
    );
  }
}