import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_one_time_password_purpose_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/providers/login_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/verification/verification_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginTwoFactorAuthenticationView extends ConsumerWidget {
  const LoginTwoFactorAuthenticationView({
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
      loginControllerProvider.select(
        (value) => value.user.email,
      ),
    );

    return Column(
      children: [
        // Image
        AppImageWidget(
          path: appAssets.pinCode,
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
          purpose: AuthOneTimePasswordPurposeEnum.twoFactorAuthentication,
          onVerified: (
            String pinCode,
          ) async {
            final controller = ref.read(
              loginControllerProvider.notifier,
            );
            await controller.login(
              pinCodeForTwoFactorAuthentication: pinCode,
              onSuccess: (
                bool isTwoFactorAuthenticationRequired,
                String message,
              ) async {
                context.loginToDashboard();
                context.pop();
              },
              onFailure: (
                String message,
                DialogTypeEnum dialogTypeEnum,
              ) async {
                await context.showAlertDialog<void>(
                  message: message,
                  dialogTypeEnum: dialogTypeEnum,
                  onClose: () {},
                );
              },
            );
          },
        ),
      ],
    );
  }
}