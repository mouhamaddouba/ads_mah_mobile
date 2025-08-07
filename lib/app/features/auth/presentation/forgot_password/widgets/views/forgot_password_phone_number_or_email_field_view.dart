import 'package:ads_mah_mobile/app/features/auth/providers/auth_phone_number_or_email_title_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../global_widgets/app_text_field_widget.dart';
import '../../hooks/forgot_password_phone_number_or_email_hook.dart';

class ForgotPasswordPhoneNumberOrEmailFieldView extends HookConsumerWidget {
  const ForgotPasswordPhoneNumberOrEmailFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final phoneNumberOrEmailTextEditingController = useForgotPasswordPhoneNumberOrEmail(
      ref: ref,
    );

    final title = ref.read(
      authPhoneNumberOrEmailTitleControllerProvider,
    );

    return AppLabelValueWidget(
      label: title,
      valueWidget: AppTextFieldWidget(
        textAlign: TextAlign.start,
        textController: phoneNumberOrEmailTextEditingController,
        hintText: ' ',
        textInputAction: TextInputAction.done,
      ),
      isRequired: true,
    );
  }
}
