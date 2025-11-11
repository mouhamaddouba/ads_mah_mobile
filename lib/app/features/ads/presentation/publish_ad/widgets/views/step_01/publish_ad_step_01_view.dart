import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/widgets/views/step_01/publish_ad_step_01_title_input_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_01_ad_type_input_view.dart';
import 'publish_ad_step_01_category_input_view.dart';
import 'publish_ad_step_01_navigation_view.dart';

class PublishAdStep01View extends StatelessWidget {
  const PublishAdStep01View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Column(
      children: [
        // Category input
        PublishAdStep01CategoryInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Ad type
        PublishAdStep01AdTypeInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title input
        PublishAdStep01TitleInputView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        PublishAdStep01NavigationView(),
      ],
    );
  }
}