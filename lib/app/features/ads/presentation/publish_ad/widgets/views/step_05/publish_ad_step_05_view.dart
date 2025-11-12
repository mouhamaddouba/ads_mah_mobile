import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_05_description_input_view.dart';
import 'publish_ad_step_05_navigation_view.dart';
import 'publish_ad_step_05_title_input_view.dart';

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
        // Title
        PublishAdStep05TitleInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Description
        PublishAdStep05DescriptionInputView(),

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