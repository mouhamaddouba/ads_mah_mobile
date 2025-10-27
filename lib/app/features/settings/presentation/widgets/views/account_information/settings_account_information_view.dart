import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../../hooks/settings_bio_hook.dart';
import '../../../hooks/settings_first_name_hook.dart';
import '../../../hooks/settings_last_name_hook.dart';
import '../../../hooks/settings_username_hook.dart';
import '../../../providers/settings_controller_provider.dart';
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
    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: const [
          // Personal title
          SettingsAccountInformationPersonalTitleView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // First name
          SettingsAccountInformationFirstNameView(),

          // // Space
          // Gap(
          //   AppDimensions.marginOrPadding10,
          // ),
          //
          // // Last name
          // SettingsAccountInformationLastNameView(),

          // // Space
          // Gap(
          //   AppDimensions.marginOrPadding10,
          // ),
          //
          // // Username
          // SettingsAccountInformationUsernameView(),
          //
          // // Space
          // Gap(
          //   AppDimensions.marginOrPadding10,
          // ),
          //
          // // Date of birth
          // SettingsAccountInformationDateOfBirthView(),
          //
          // // Space
          // Gap(
          //   AppDimensions.marginOrPadding10,
          // ),
          //
          // // Bio
          // SettingsAccountInformationBioView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Save
          SettingsAccountInformationSaveView(),
        ],
      ),
    );
  }
}