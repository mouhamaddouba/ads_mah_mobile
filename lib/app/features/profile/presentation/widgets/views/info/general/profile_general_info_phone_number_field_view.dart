import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/is_rtl_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../hooks/general/profile_phone_number_hook.dart';
import '../../../../providers/profile_controller_provider.dart';

class ProfileGeneralInfoPhoneNumberFieldView extends HookConsumerWidget {
  const ProfileGeneralInfoPhoneNumberFieldView({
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

    final isRtl = ref.read(
      isRtlProvider,
    );

    final phoneNumberTextEditingController = useProfilePhoneNumber(
      ref: ref,
      // initialText: user?.phoneNumber ?? '',
      initialText: '',
    );

    return AppTextFieldWidget(
      // text: user?.phoneNumber ?? '',
      text: '',
      textController: phoneNumberTextEditingController,
      prefixIconData: Icons.phone_android_outlined,
      hintText: AppConstants.spaceText01,
      isEnabled: false,
      textAlign: isRtl ? TextAlign.end : TextAlign.start,
      textDirection: TextDirection.ltr,
    );
  }
}