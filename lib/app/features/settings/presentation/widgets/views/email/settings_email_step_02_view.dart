import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'settings_email_input_view.dart';
import 'settings_email_save_view.dart';

class SettingsEmailStep02View extends ConsumerWidget {
  const SettingsEmailStep02View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    return Column(
      children: [
        // Image
        AppImageWidget(
          path: appAssets.emailFlavor,
          width: AppDimensions.width100,
          height: AppDimensions.height100,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // New email title
        AppTextWidget(
          context.localization.newEmail,
          textAlign: TextAlign.center,
          fontSize: AppDimensions.fontSize20,
          fontWeight: FontWeight.w800,
          textColor: context.theme.textTheme.bodySmall!.color,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // New email
        const SettingsEmailInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Save
        const SettingsEmailSaveView(),
      ],
    );
  }
}