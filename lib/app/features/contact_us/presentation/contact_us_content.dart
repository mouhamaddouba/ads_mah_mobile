import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/contact_us_hint_view.dart';
import 'widgets/views/contact_us_image_view.dart';
import 'widgets/views/contact_us_social_media_icons_view.dart';

class ContactUsContent extends StatelessWidget {
  const ContactUsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Column(
      children: [
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Image
        ContactUsImageView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Hint
        ContactUsHintView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Social media icons
        ContactUsSocialMediaIconsView(),
      ],
    );
  }
}
