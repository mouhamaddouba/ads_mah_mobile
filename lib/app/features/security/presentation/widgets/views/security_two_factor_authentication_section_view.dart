import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/security_two_factor_authentication_step_enum.dart';
import '../../providers/security_controller_provider.dart';
import '../security_section_card_widget.dart';
import 'two_factor_authentication/security_two_factor_authentication_steps_container_view.dart';

class SecurityTwoFactorAuthenticationSectionView extends ConsumerWidget {
  const SecurityTwoFactorAuthenticationSectionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isTwoFactorAuthEnabled = ref.watch(
      securityControllerProvider.select(
        (value) => value.user.isTwoFactorAuthEnabled,
      ),
    );

    final twoFactorAuthenticationEnabledIcon = ref.read(
      securityControllerProvider.select(
        (value) => value.twoFactorAuthenticationEnabledIcon,
      ),
    );

    final twoFactorAuthenticationEnabledColor = ref.read(
      securityControllerProvider.select(
        (value) => value.twoFactorAuthenticationEnabledColor,
      ),
    );

    final isDoingOperation = ref.watch(
      securityControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    return SecuritySectionCardWidget(
      icon: twoFactorAuthenticationEnabledIcon,
      iconColor: twoFactorAuthenticationEnabledColor,
      iconBackground: twoFactorAuthenticationEnabledColor.applyOpacity(
        value: 0.25,
      ),
      title: context.localization.twoFactorAuthentication,
      content: AppTextWidget(
        isTwoFactorAuthEnabled
            ? context.localization.yourAccountHasAnEnhancedProtectionLevel
            : context.localization.yourAccountProtectionIsWeakBecauseThisFeatureIsDisabled,
        // textColor: context.theme.colorScheme.primary,
        fontWeight: FontWeight.w400,
        fontSize: AppDimensions.fontSize16,
      ),
      onTap: isDoingOperation
          ? null
          : () async {
              final controller = ref.read(
                securityControllerProvider.notifier,
              );
              controller.updateTwoFactorAuthenticationStep(
                twoFactorAuthStep: SecurityTwoFactorAuthenticationStepEnum.values.first,
              );

              await context.showAlertDialog(
                dialogTypeEnum: DialogTypeEnum.neutral,
                onClose: () {},
                content: const SecurityTwoFactorAuthenticationStepsContainerView(),
              );
            },
    );
  }
}