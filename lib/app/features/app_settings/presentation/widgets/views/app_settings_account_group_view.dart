import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/routing/profile_routing.dart';
import 'package:flutter/material.dart';

import '../../values/account_texts.dart';
import '../app_settings_group_widget.dart';
import '../app_settings_row_widget.dart';

/// Personal information and security of the signed in account.
class AppSettingsAccountGroupView extends StatelessWidget {
  final bool isTwoFactorEnabled;

  const AppSettingsAccountGroupView({
    super.key,
    required this.isTwoFactorEnabled,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final texts = AccountTexts.of(context);

    return AppSettingsGroupWidget(
      title: texts.accountGroup,
      children: [
        AppSettingsRowWidget(
          icon: Icons.badge_outlined,
          tint: const Color(0xFF7A6BC4),
          title: texts.personalInfo,
          subtitle: texts.personalInfoSubtitle,
          onTap: () => context.profileToSettings(),
        ),
        AppSettingsRowWidget(
          icon: isTwoFactorEnabled ? Icons.verified_user_outlined : Icons.shield_outlined,
          tint: isTwoFactorEnabled ? const Color(0xFF1F6E54) : const Color(0xFFC9772A),
          title: context.localization.connectionAndSecurity,
          subtitle: texts.securitySubtitle,
          onTap: () => context.profileToSecurity(),
        ),
      ],
    );
  }
}
