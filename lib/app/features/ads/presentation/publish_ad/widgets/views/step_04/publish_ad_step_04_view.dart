import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/widgets/views/step_04/publish_ad_step_04_price_input_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_04_give_away_input_view.dart';
import 'publish_ad_step_04_navigation_view.dart';

class PublishAdStep04View extends StatelessWidget {
  const PublishAdStep04View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Column(
      children: [
        // Giveaway input
        PublishAdStep04GiveAwayInputView(),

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
        PublishAdStep04NavigationView(),
      ],
    );
  }
}