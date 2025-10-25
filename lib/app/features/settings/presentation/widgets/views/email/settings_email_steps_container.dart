import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/settings_email_step_enum.dart';
import '../../../providers/settings_controller_provider.dart';
import 'settings_email_step_01_view.dart';
import 'settings_email_step_02_view.dart';

class SettingsEmailStepsContainer extends ConsumerWidget {
  const SettingsEmailStepsContainer({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final emailEditStep = ref.watch(settingsControllerProvider.select(
      (value) => value.emailEditStep,
    ));

    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: switch (emailEditStep) {
        SettingsEmailStepEnum.step01 => const SettingsEmailStep01View(),
        SettingsEmailStepEnum.step02 => const SettingsEmailStep02View(),
      },
    );
  }
}