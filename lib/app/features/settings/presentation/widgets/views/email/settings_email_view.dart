import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/settings_controller_provider.dart';
import 'settings_email_steps_container.dart';

class SettingsEmailView extends StatelessWidget {
  const SettingsEmailView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            // Verified icon
            const AppIconWidget(
              iconData: Icons.verified_user_outlined,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Email address
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef ref,
                  Widget? child,
                ) {
                  final email = ref.watch(
                    settingsControllerProvider.select(
                      (value) => value.user.email,
                    ),
                  );

                  return AppTextWidget(
                    email,
                    textAlign: TextAlign.start,
                  );
                },
              ),
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Edit steps start
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final isDoingOperation = ref.watch(
              settingsControllerProvider.select(
                (value) => value.isDoingOperation,
              ),
            );

            final isAllowedToEdit = !isDoingOperation;

            return AppButtonWidget(
              text: context.localization.edit,
              disabled: !isAllowedToEdit,
              isGradient: false,
              onPressed: () async {
                await context.showAlertDialog(
                  dialogTypeEnum: DialogTypeEnum.neutral,
                  onClose: () {},
                  content: const SettingsEmailStepsContainer(),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
