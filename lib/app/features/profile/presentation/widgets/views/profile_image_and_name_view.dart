import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/widgets/views/info/general/profile_general_info_name_field_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/profile_controller_provider.dart';
import 'info/general/profile_general_info_image_view.dart';
import 'profile_name_view.dart';

class ProfileImageAndNameView extends StatelessWidget {
  const ProfileImageAndNameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: const [
        // Image
        ProfileGeneralInfoImageView(),

        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Name
        ProfileNameView(),
      ],
    );
  }
}