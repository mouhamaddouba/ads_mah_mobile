import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/security_protection_level_color_provider.dart';
import '../../providers/security_controller_provider.dart';
import '../security_section_card_widget.dart';
import 'password_change/security_password_change_view.dart';

class SecurityPasswordSectionView extends ConsumerWidget {
  const SecurityPasswordSectionView({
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
    final passwordUpdatedAt = ref.watch(
      securityControllerProvider.select(
        (value) => value.user.passwordUpdatedAt,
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
      title: context.localization.password,
      subTitle: '${context.localization.lastUpdatedSince} $passwordUpdatedAt',
      onTap: isDoingOperation
          ? null
          : () async {
              await context.showAlertDialog(
                dialogTypeEnum: DialogTypeEnum.neutral,
                onClose: () {},
                content: const SecurityPasswordChangeView(),
              );
            },
    );
  }
}