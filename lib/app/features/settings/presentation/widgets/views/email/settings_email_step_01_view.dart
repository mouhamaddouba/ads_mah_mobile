import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_one_time_password_purpose_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/verification/verification_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/settings_email_step_enum.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsEmailStep01View extends ConsumerWidget {
  const SettingsEmailStep01View({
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

    final email = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    return Column(
      children: [
        // Image
        AppImageWidget(
          path: appAssets.pincode,
          width: AppDimensions.width100,
          height: AppDimensions.height100,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Pincode verification
        VerificationView(
          isMessageWithCheckSpam: false,
          // email: user?.email ?? '',
          email: email,
          purpose: AuthOneTimePasswordPurposeEnum.changeEmail,
          onVerified: (
            String pincode,
          ) {
            final controller = ref.read(
              settingsControllerProvider.notifier,
            );
            controller.updatePinCode(
              pinCode: pincode,
            );
            controller.updateEmailEditStep(
              emailEditStep: SettingsEmailStepEnum.step02,
            );
          },
        ),
      ],
    );
  }
}