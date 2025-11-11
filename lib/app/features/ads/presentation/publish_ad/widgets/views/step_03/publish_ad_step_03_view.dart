import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'publish_ad_step_03_images_input_view.dart';
import 'publish_ad_step_03_navigation_view.dart';

class PublishAdStep03View extends StatelessWidget {
  const PublishAdStep03View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Tip
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            context.localization.addRelevantImagesForYourClassifiedAd,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Images input
        const PublishAdStep03ImagesInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        const PublishAdStep03NavigationView(),
      ],
    );
  }
}