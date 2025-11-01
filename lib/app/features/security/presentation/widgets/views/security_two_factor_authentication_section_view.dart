import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/security_two_factor_authentication_step_enum.dart';
import '../../../providers/security_protection_level_color_provider.dart';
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
    final protectionLevelColor = ref.read(
      securityProtectionLevelColorProvider(
        'a',
      ),
    );

    final isDoingOperation = ref.watch(
      securityControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    return SecuritySectionCardWidget(
      icon: Icons.verified_user,
      iconColor: protectionLevelColor,
      iconBackground: protectionLevelColor.applyOpacity(
        value: 0.25,
      ),
      title: context.localization.twoFactorAuthentication,
      subTitle: context.localization.yourAccountProtectionIsWeakBecauseThisFeatureIsDisabled,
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