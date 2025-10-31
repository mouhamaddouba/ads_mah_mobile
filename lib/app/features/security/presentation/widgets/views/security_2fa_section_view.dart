import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/security_protection_level_color_provider.dart';
import '../../providers/security_controller_provider.dart';
import '../security_section_card_widget.dart';

class Security2FASectionView extends ConsumerWidget {
  const Security2FASectionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final protectionLevelColor = ref.read(securityProtectionLevelColorProvider('a'));
    final passwordUpdatedAt = ref.read(securityControllerProvider.select(
      (value) => value.user.passwordUpdatedAt,
    ));

    return SecuritySectionCardWidget(
      icon: Icons.verified_user,
      iconColor: protectionLevelColor,
      iconBackground: protectionLevelColor.applyOpacity(
        value: 0.25,
      ),
      title: context.localization.twoFactorAuthentication,
      subTitle: '${context.localization.yourAccountProtectionIsWeakBecauseThisFeatureIsDisabled} $passwordUpdatedAt',
      onTap: () {},
    );
  }
}