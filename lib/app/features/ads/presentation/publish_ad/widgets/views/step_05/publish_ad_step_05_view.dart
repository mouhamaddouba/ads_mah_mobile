import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/widgets/views/step_05/publish_ad_step_05_price_input_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_05_give_away_input_view.dart';
import 'publish_ad_step_05_navigation_view.dart';

class PublishAdStep05View extends StatelessWidget {
  const PublishAdStep05View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Column(
      children: [
        // Giveaway input
        PublishAdStep05GiveAwayInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Price input
        PublishAdPriceInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        PublishAdStep05NavigationView(),
      ],
    );
  }
}
