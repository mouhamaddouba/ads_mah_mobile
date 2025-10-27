import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/constants/auth_constants.dart';
import '../../../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../hooks/register_first_name_hook.dart';
import '../../../hooks/register_last_name_hook.dart';
import '../../../hooks/register_bio_hook.dart';
import '../../../providers/register_controller_provider.dart';

class RegisterStep03BioView extends HookConsumerWidget {
  const RegisterStep03BioView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final bio = ref.watch(
      registerControllerProvider.select(
        (value) => value.user.bio,
      ),
    );

    final bioTextEditingController = useRegisterBio(
      ref: ref,
      initialText: bio,
    );

    final isBioValid = ref.read(
      registerControllerProvider.select(
        (value) => value.user.isBioValid,
      ),
    );

    final isBioEmpty = bioTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.bio,
      valueWidget: AppTextFieldWidget(
        text: bio,
        textController: bioTextEditingController,
        maxLength: AuthConstants.userBioMaxCharacters,
        minLines: 5,
        maxLines: 5,
        keyboardType: TextInputType.multiline,
        textAlign: TextAlign.start,
        prefixIconData: Icons.description_rounded,
        hintText: ' ',
      ),
      description: isBioEmpty
          ? null
          : isBioValid
              ? null
              : context.localization.invalidBio,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}
