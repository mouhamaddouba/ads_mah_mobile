import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_02_category_specs_input_view.dart';
import 'publish_ad_step_02_navigation_view.dart';

class PublishAdStep02View extends StatelessWidget {
  const PublishAdStep02View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: const [
        // Category specs input
        PublishAdStep02CategorySpecsInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        PublishAdStep02NavigationView(),
      ],
    );
  }
}