import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_personal_title_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/hooks/register_last_name_hook.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_choose_date_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../hooks/register_bio_hook.dart';
import '../../../hooks/register_first_name_hook.dart';
import '../../../hooks/register_residence_location_hook.dart';
import '../../../hooks/register_username_hook.dart';
import '../../../providers/register_controller_provider.dart';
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