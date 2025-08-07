import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../hooks/general/profile_email_hook.dart';
import '../../../../providers/profile_controller_provider.dart';

class ProfileGeneralInfoEmailFieldView extends HookConsumerWidget {
  const ProfileGeneralInfoEmailFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final user = ref
        .read(
          profileControllerProvider,
        )
        .user;

    final emailTextEditingController = useProfileEmail(
      ref: ref,
      initialText: user?.email ?? '',
    );

    return AppTextFieldWidget(
      text: user?.email ?? '',
      textController: emailTextEditingController,
      prefixIconData: Icons.email_outlined,
      textAlign: TextAlign.start,
      hintText: AppConstants.spaceText01,
      isEnabled: false,
    );
  }
}
