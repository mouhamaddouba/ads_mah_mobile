import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/confirm_account_email_confirmation_code_hook.dart';

class ConfirmAccountEmailConfirmationCodeFieldView extends HookConsumerWidget {
  const ConfirmAccountEmailConfirmationCodeFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final emailConfirmationCodeTextEditingController = useConfirmAccountEmailConfirmationCode(
      ref: ref,
    );

    return AppTextFieldWidget(
      textAlign: TextAlign.start,
      textController: emailConfirmationCodeTextEditingController,
      hintText: ' ',
      textInputAction: TextInputAction.done,
    );
  }
}
