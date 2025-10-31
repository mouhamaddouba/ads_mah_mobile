import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/security_protection_level_color_provider.dart';
import '../../providers/security_controller_provider.dart';
import '../security_section_card_widget.dart';

class SecurityConnectedDevicesSectionView extends ConsumerWidget {
  const SecurityConnectedDevicesSectionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final protectionLevelColor = ref.read(
      securityProtectionLevelColorProvider(
        'c',
      ),
    );
    final passwordUpdatedAt = ref.read(
      securityControllerProvider.select(
        (value) => value.user.passwordUpdatedAt,
      ),
    );

    return SecuritySectionCardWidget(
      icon: Icons.devices,
      title: context.localization.connectedDevices,
      subTitle: '${context.localization.processing}...',
      onTap: () {},
    );
  }
}