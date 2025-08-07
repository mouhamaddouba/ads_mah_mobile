import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../hooks/general/profile_nick_name_hook.dart';
import '../../../../providers/profile_controller_provider.dart';

class ProfileGeneralInfoNameFieldView extends HookConsumerWidget {
  const ProfileGeneralInfoNameFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      profileControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final user = ref
        .read(
          profileControllerProvider,
        )
        .user;

    final nickNameTextEditingController = useProfileNickName(
      ref: ref,
      initialText: user?.nickName ?? '',
    );

    return AppTextFieldWidget(
      text: user?.nickName ?? '',
      textController: nickNameTextEditingController,
      prefixIconData: MdiIcons.accountOutline,
      textAlign: TextAlign.start,
      hintText: null,
      isEnabled: isEditingMode,
    );
  }
}
