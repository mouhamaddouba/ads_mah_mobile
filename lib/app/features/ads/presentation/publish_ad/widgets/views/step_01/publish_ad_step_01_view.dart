import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/widgets/views/step_01/publish_ad_step_01_title_input_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_01_category_input_view.dart';

class PublishAdStep01View extends StatelessWidget {
  const PublishAdStep01View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Title input
        PublishAdStep01TitleInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Category input
        PublishAdStep01CategoryInputView(),
      ],
    );
  }
}