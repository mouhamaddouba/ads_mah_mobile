import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../hooks/settings_email_hook.dart';
import '../../hooks/settings_first_name_hook.dart';
import '../../hooks/settings_username_hook.dart';
import '../../providers/settings_controller_provider.dart';

class SettingsEmailEditEmailView extends HookConsumerWidget {
  const SettingsEmailEditEmailView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final user = ref
        .read(
          settingsControllerProvider,
        )
        .user;

    final emailTextEditingController = useSettingsEmail(
      ref: ref,
      initialText: user?.email ?? '',
    );

    final email = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user?.email,
      ),
    );

    final isEmailEmpty = email?.isEmpty ?? true;

    final isEmailValid = email == null
        ? false
        : AppValidationUtils.isEmailValid(
            email: email,
          );

    final isSavingUser = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isSavingUser,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.newEmail,
      valueWidget: AppTextFieldWidget(
        // textColor: isEmailValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
        isEnabled: !isSavingUser,
        // textDirection: TextDirection.ltr,
        textController: emailTextEditingController,
        hintText: ' ',
        prefixIconData: MdiIcons.email,
        textAlign: TextAlign.start,
        keyboardType: TextInputType.emailAddress,
      ),
      isRequired: true,
      description: isEmailEmpty
          ? null
          : !isEmailValid
              ? context.localization.invalidEmail
              : null,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}