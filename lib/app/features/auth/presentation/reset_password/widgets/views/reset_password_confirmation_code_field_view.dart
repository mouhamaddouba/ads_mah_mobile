import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/reset_password_confirmation_code_hook.dart';

class ResetPasswordConfirmationCodeFieldView extends HookConsumerWidget {
  const ResetPasswordConfirmationCodeFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final confirmationCodeTextEditingController = useResetPasswordConfirmationCode(
      ref: ref,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppLabelValueWidget(
          label: context.localization.verificationCode,
          valueWidget: AppTextFieldWidget(
            textAlign: TextAlign.start,
            textController: confirmationCodeTextEditingController,
            hintText: ' ',
          ),
          isRequired: true,
        ),
      ],
    );
  }
}
