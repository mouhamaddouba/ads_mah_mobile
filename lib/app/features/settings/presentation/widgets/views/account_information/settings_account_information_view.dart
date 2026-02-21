import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'settings_account_information_bio_view.dart';
import 'settings_account_information_date_of_birth_view.dart';
import 'settings_account_information_first_name_view.dart';
import 'settings_account_information_last_name_view.dart';
import 'settings_account_information_personal_title_view.dart';
import 'settings_account_information_save_view.dart';
import 'settings_account_information_username_view.dart';

class SettingsAccountInformationView extends StatelessWidget {
  const SettingsAccountInformationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        // Personal title
        SettingsAccountInformationPersonalTitleView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // First name
        SettingsAccountInformationFirstNameView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Last name
        SettingsAccountInformationLastNameView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Username
        SettingsAccountInformationUsernameView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Date of birth
        SettingsAccountInformationDateOfBirthView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Bio
        SettingsAccountInformationBioView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Save
        SettingsAccountInformationSaveView(),
      ],
    );
  }
}
