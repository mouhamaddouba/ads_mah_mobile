import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../hooks/general/profile_username_hook.dart';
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

    final usernameTextEditingController = useProfileUsername(
      ref: ref,
      // initialText: user?.username ?? '',
      initialText: 'testing',
    );

    return AppTextFieldWidget(
      // text: user?.username ?? '',
      text: 'testing',
      textController: usernameTextEditingController,
      prefixIconData: MdiIcons.accountOutline,
      textAlign: TextAlign.start,
      hintText: null,
      isEnabled: isEditingMode,
    );
  }
}