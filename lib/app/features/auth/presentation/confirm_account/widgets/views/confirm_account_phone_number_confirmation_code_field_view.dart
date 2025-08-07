import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/confirm_account_phone_number_confirmation_code_hook.dart';

class ConfirmAccountPhoneNumberConfirmationCodeFieldView extends HookConsumerWidget {
  const ConfirmAccountPhoneNumberConfirmationCodeFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final phoneNumberConfirmationCodeTextEditingController = useConfirmAccountPhoneNumberConfirmationCode(
      ref: ref,
    );

    return AppTextFieldWidget(
      textAlign: TextAlign.start,
      textController: phoneNumberConfirmationCodeTextEditingController,
      hintText: ' ',
      textInputAction: TextInputAction.done,
    );
  }
}
