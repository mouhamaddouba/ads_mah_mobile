import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'profile_general_info_fields_view.dart';
import 'profile_general_info_image_view.dart';

class ProfileGeneralInfoView extends StatelessWidget {
  const ProfileGeneralInfoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Image
        const ProfileGeneralInfoImageView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Fields
        ProfileGeneralInfoFieldsView(),
      ],
    );
  }
}
