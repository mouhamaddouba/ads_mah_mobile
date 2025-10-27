import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../../../providers/auth_password_strength_color_provider.dart';
import '../../../../../providers/auth_password_strength_name_provider.dart';
import '../../../hooks/register_first_name_hook.dart';
import '../../../hooks/register_last_name_hook.dart';
import '../../../hooks/register_password_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep05PasswordStrengthView extends ConsumerWidget {
  const RegisterStep05PasswordStrengthView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final password = ref.watch(
      registerControllerProvider.select(
        (value) => value.password,
      ),
    );

    final passwordStrengthName = ref.read(
      authPasswordStrengthNameProvider(
        password,
      ),
    );

    final passwordStrengthColor = ref.read(
      authPasswordStrengthColorProvider(
        password,
      ),
    );

    final isPasswordRepeatedCorrectly = ref.watch(
      registerControllerProvider.select(
        (value) => value.isPasswordRepeatedCorrectly,
      ),
    );

    final isPasswordValid = ref.read(
      registerControllerProvider.select(
        (value) => value.isPasswordValid,
      ),
    );

    final isPaswordValidAndRepeated = isPasswordRepeatedCorrectly && isPasswordValid;

    if (!isPaswordValidAndRepeated) {
      return SizedBox.shrink();
    }

    // Password strength title
    return AppTextWidget(
      '${context.localization.passwordStrength} ',
      textAlign: TextAlign.center,
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w600,
      textColor: context.theme.textTheme.bodySmall!.color,
      children: [
        // Password strength
        AppTextWidget(
          passwordStrengthName,
          textAlign: TextAlign.center,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w800,
          textColor: passwordStrengthColor,
        ),
      ],
    ).addMargin(
      top: AppDimensions.marginOrPadding24,
    );
  }
}
