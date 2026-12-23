import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/routing/dashboard_routing.dart';
import 'package:ads_mah_mobile/app/features/settings/core/values/enums/settings_about_app_section_enum.dart';
import 'package:flutter/material.dart';

import '../../values/account_texts.dart';
import '../app_settings_group_widget.dart';
import '../app_settings_row_widget.dart';

/// Who we are, privacy, terms and a way to reach us.
class AppSettingsAboutGroupView extends StatelessWidget {
  const AppSettingsAboutGroupView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final texts = AccountTexts.of(context);
    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.55);

    return AppSettingsGroupWidget(
      title: texts.aboutGroup,
      children: [
        AppSettingsRowWidget(
          icon: Icons.info_outline_rounded,
          tint: muted,
          title: context.localization.whoAreWe,
          onTap: () => context.toAbout(type: SettingsAboutAppSectionEnum.aboutUsText),
        ),
        AppSettingsRowWidget(
          icon: Icons.privacy_tip_outlined,
          tint: muted,
          title: context.localization.privacyPolicy,
          onTap: () => context.toAbout(type: SettingsAboutAppSectionEnum.privacyPolicyText),
        ),
        AppSettingsRowWidget(
          icon: Icons.description_outlined,
          tint: muted,
          title: context.localization.termsAndConditions,
          onTap: () => context.toAbout(type: SettingsAboutAppSectionEnum.termsConditionsText),
        ),
        AppSettingsRowWidget(
          icon: Icons.support_agent_rounded,
          tint: muted,
          title: context.localization.contactUs,
          onTap: () => context.toContactUs(),
        ),
      ],
    );
  }
}
