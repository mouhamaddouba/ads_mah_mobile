import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/settings_controller_provider.dart';

class SettingsDeleteAccountSaveView extends ConsumerWidget {
  const SettingsDeleteAccountSaveView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDeletingUser = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isDeletingUser,
      ),
    );

    final isLoading = isDeletingUser;

    // Loading circle
    if (isLoading) {
      return const Center(
        child: AppProgressWidget(
          size: AppDimensions.circleSize44,
        ),
      );
    }

    // Save button
    return AppButtonWidget(
      text: context.localization.delete,
      color: AppColors.black01,
      // disabled: !isInputValid,
      isGradient: false,
      onPressed: () {
        // Delete user call after showing a confirmation popup
      },
    );
  }
}