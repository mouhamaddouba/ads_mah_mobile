import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/hooks/forgot_password_email_hook.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../providers/forgot_password_controller_provider.dart';

class ForgotPasswordStep01EmailView extends HookConsumerWidget {
  const ForgotPasswordStep01EmailView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final email = ref.watch(
      forgotPasswordControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    final emailTextEditingController = useForgotPasswordEmail(
      ref: ref,
      initialText: email,
    );

    final isEmailValid = ref.read(
      forgotPasswordControllerProvider.select(
        (value) => value.user.isEmailValid,
      ),
    );

    final isEmailEmpty = emailTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.email,
      valueWidget: AppTextFieldWidget(
        text: email,
        textController: emailTextEditingController,
        hintText: ' ',
        prefixIconData: MdiIcons.email,
        textAlign: TextAlign.start,
        keyboardType: TextInputType.emailAddress,
      ),
      isRequired: true,
      description: isEmailEmpty
          ? null
          : isEmailValid
              ? null
              : context.localization.invalidEmail,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
