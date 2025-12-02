import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/widgets/views/filter/ads_filter_ad_type_input_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../ads_filter_header_widget.dart';

class AdsFilterAdTypeView extends StatelessWidget {
  const AdsFilterAdTypeView({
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
          title: context.localization.adType,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Input
        const AdsFilterAdTypeInputView(),
      ],
    );
  }
}