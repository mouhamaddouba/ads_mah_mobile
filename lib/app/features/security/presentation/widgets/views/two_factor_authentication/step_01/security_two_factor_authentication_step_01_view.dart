import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/security_two_factor_authentication_step_enum.dart';
import '../../../../providers/security_controller_provider.dart';

class SecurityTwoFactorAuthenticationStep01View extends StatelessWidget {
  const SecurityTwoFactorAuthenticationStep01View({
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
              path: appAssets.twoFactorAuthentication,
              width: AppDimensions.width100,
              height: AppDimensions.height100,
            );
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Log in using two-factor authentication title
        AppTextWidget(
          context.localization.logInByTwoFactorAuthentication,
          textAlign: TextAlign.start,
          fontSize: AppDimensions.fontSize20,
          fontWeight: FontWeight.w800,
          textColor: context.theme.textTheme.bodySmall!.color,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Verification code will be sent via SMS or email each time you log in tip
        AppTextWidget(
          context.localization.verificationCodeWillBeSentViaSmsOrEmailEachTimeYouTryToLogIn,
          textAlign: TextAlign.start,
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w400,
          textColor: context.theme.textTheme.bodySmall!.color,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Send code via email to enable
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

            return AppRippleWidget(
              color: AppColors.fillingSecondary,
              highlightColor: AppColors.gray03.applyOpacity(
                value: AppConstants.opacity_02,
              ),
              onTap: () {
                final controller = ref.read(
                  securityControllerProvider.notifier,
                );
                controller.updateTwoFactorAuthenticationStep(
                  twoFactorAuthStep: SecurityTwoFactorAuthenticationStepEnum.step02,
                );
              },
              child: AppContainerWidget(
                color: AppColors.transparent,
                child: Row(
                  children: [
                    // Send verification code via email to enable
                    Expanded(
                      child: AppTextWidget(
                        '${context.localization.sendVerificationCodeViaEmailToEnableOrDisable}\n$email',
                        textAlign: TextAlign.start,
                        fontSize: AppDimensions.fontSize16,
                        fontWeight: FontWeight.w400,
                        textColor: context.theme.textTheme.bodySmall!.color,
                      ),
                    ),

                    // Space
                    const Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Arrow button
                    AppIconWidget(
                      iconData: Icons.arrow_forward,
                      color: context.theme.colorScheme.primary,
                      withBackground: true,
                      backgroundColor: context.theme.colorScheme.surface,
                      backgroundSize: AppDimensions.iconSize40,
                      backgroundRadius: AppDimensions.radius06,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}