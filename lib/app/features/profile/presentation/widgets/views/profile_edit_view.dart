import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/providers/profile_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProfileEditView extends ConsumerWidget {
  const ProfileEditView({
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

    if (isEditingMode) {
      return const SizedBox.shrink();
    }

    return AppIconButtonWidget(
      iconData: Icons.edit_outlined,
      color: context.theme.colorScheme.secondary,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      onTap: () {
        final controller = ref.read(
          profileControllerProvider.notifier,
        );

        controller.toggleEditingMode();
      },
    );
  }
}
