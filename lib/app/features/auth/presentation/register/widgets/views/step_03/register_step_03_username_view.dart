import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../hooks/register_first_name_hook.dart';
import '../../../hooks/register_last_name_hook.dart';
import '../../../hooks/register_username_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep03UsernameView extends HookConsumerWidget {
  const RegisterStep03UsernameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final username = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.username,
      ),
    );

    final usernameTextEditingController = useRegisterUsername(
      ref: ref,
      initialText: username,
    );

    final isUsernameValid = ref.read(
      registerControllerProvider.select(
        (value) => value.user.isUsernameValid,
      ),
    );

    final isUsernameEmpty = usernameTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.username,
      valueWidget: AppTextFieldWidget(
        text: username,
        textController: usernameTextEditingController,
        keyboardType: TextInputType.name,
        textAlign: TextAlign.start,
        prefixIconData: Icons.short_text_rounded,
        hintText: ' ',
      ),
      isRequired: true,
      description: isUsernameEmpty
          ? null
          : isUsernameValid
              ? null
              : context.localization.invalidUsername,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
