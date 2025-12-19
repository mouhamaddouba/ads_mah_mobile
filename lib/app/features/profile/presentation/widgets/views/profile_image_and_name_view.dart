import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'profile_image_view.dart';
import 'profile_name_view.dart';

class ProfileImageAndNameView extends StatelessWidget {
  const ProfileImageAndNameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Row(
      children: [
        // Image
        ProfileImageView(),
        // ProfileGeneralInfoImageView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Name
        Expanded(
          child: ProfileNameView(),
        ),
      ],
    );
  }
}