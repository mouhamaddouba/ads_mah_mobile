import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_04_address_view.dart';
import 'publish_ad_step_04_navigation_view.dart';

class PublishAdStep04View extends StatelessWidget {
  const PublishAdStep04View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Address input
        const PublishAdStep04AddressView(),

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
