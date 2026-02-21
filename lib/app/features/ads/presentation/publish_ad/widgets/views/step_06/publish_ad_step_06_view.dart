import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_06_description_input_view.dart';
import 'publish_ad_step_06_navigation_view.dart';
import 'publish_ad_step_06_title_input_view.dart';

class PublishAdStep06View extends StatelessWidget {
  const PublishAdStep06View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Column(
      children: [
        // Title
        PublishAdStep06TitleInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Description
        PublishAdStep06DescriptionInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        PublishAdStep06NavigationView(),
      ],
    );
  }
}