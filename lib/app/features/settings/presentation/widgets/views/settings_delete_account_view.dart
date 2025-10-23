import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/settings_controller_provider.dart';

class SettingsDeleteAccountView extends HookConsumerWidget {
  const SettingsDeleteAccountView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          // Delete account
          AppButtonWidget(
            text: context.localization.delete,
            // disabled: !inputIsValid,
            color: AppColors.black01,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                settingsControllerProvider.notifier,
              );

              // controller.step03Next();
            },
          ),
        ],
      ),
    );
  }
}