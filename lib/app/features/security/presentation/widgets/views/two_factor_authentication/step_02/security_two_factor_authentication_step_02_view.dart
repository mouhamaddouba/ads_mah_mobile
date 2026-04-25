import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/verification/verification_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../auth/core/values/enums/auth_one_time_password_purpose_enum.dart';
import '../../../../providers/security_controller_provider.dart';

class SecurityTwoFactorAuthenticationStep02View extends StatelessWidget {
  const SecurityTwoFactorAuthenticationStep02View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Image
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final appAssets = ref.read(
              appAssetsProvider,
            );

            return AppImageWidget(
              path: appAssets.pinCode,
              width: AppDimensions.width100,
              height: AppDimensions.height100,
            );
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Pincode verification
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final email = ref.read(
              securityControllerProvider.select(
                (value) => value.user.email,
              ),
            );

            return VerificationView(
              isMessageWithCheckSpam: false,
              // email: user?.email ?? '',
              email: email,
              purpose: AuthOneTimePasswordPurposeEnum.changeTwoFactorAuthentication,
              onVerified: (
                String pincode,
              ) async {
                final controller = ref.read(
                  securityControllerProvider.notifier,
                );
                controller.updatePinCode(
                  // Useless for this case but we might introduce an additional step in the future
                  pinCode: pincode,
                );
                await controller.changeTwoFactorAuthentication(
                  onSuccess: (
                    String message,
                  ) async {
                    context.pop();
                    context.showToast(
                      message,
                    );
                  },
                  onFailure: (
                    String message,
                    DialogTypeEnum dialogTypeEnum,
                  ) async {
                    await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }
}