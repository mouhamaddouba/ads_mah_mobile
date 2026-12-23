import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'register_step_03_bio_view.dart';
import 'register_step_03_date_of_birth_view.dart';
import 'register_step_03_first_name_view.dart';
import 'register_step_03_last_name_view.dart';
import 'register_step_03_navigation_view.dart';
import 'register_step_03_personal_title_view.dart';
import 'register_step_03_username_view.dart';

class RegisterStep03View extends StatelessWidget {
  const RegisterStep03View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: const [
        // Personal title
        RegisterStep03PersonalTitleView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // First name
        RegisterStep03FirstNameView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Last name
        RegisterStep03LastNameView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Username
        RegisterStep03UsernameView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Date of birth
        RegisterStep03DateOfBirthView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Bio
        RegisterStep03BioView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        RegisterStep03NavigationView(),
      ],
    );
  }
}