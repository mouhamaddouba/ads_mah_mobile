import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localization_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../hooks/register_password_confirm_hook.dart';
import '../../../hooks/register_password_hook.dart';
import '../../../hooks/register_username_hook.dart';
import '../../../providers/register_controller_provider.dart';
import 'register_step_05_navigation_view.dart';
import 'register_step_05_password_confirm_view.dart';
import 'register_step_05_password_strength_view.dart';
import 'register_step_05_password_view.dart';

class RegisterStep05View extends StatelessWidget {
  const RegisterStep05View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: const [
        // Password
        RegisterStep05PasswordView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Password confirm
        RegisterStep05PasswordConfirmView(),

        // Password strength
        RegisterStep05PasswordStrengthView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        RegisterStep05NavigationView(),
      ],
    );
  }
}
