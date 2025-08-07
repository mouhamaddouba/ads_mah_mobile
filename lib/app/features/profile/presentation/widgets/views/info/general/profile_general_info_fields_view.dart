import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'profile_general_info_email_field_view.dart';
import 'profile_general_info_name_field_view.dart';
import 'profile_general_info_phone_number_field_view.dart';

class ProfileGeneralInfoFieldsView extends StatelessWidget {
  const ProfileGeneralInfoFieldsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Name field
        AppLabelValueWidget(
          label: context.localization.name,
          valueWidget: ProfileGeneralInfoNameFieldView(),
        ),

        // Space
        const Gap(
          AppDimensions.height10,
        ),

        // Email field
        AppLabelValueWidget(
          label: context.localization.email,
          valueWidget: ProfileGeneralInfoEmailFieldView(),
        ),

        // Space
        const Gap(
          AppDimensions.height10,
        ),

        // Phone number field
        AppLabelValueWidget(
          label: context.localization.phoneNumber,
          valueWidget: ProfileGeneralInfoPhoneNumberFieldView(),
        ),
      ],
    );
  }
}
