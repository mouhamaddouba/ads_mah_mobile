import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/routing/dashboard_routing.dart';
import 'package:ads_mah_mobile/app/features/settings/core/values/enums/settings_about_app_section_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../global_widgets/app_list_tile_widget.dart';

class AppSettingsTermsAndConditionsView extends ConsumerWidget {
  const AppSettingsTermsAndConditionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final settingsService = ref.read(
    //   settingsServiceProvider,
    // );
    // final generalSetting = settingsService.general;
    //
    //
    // final localeName = ref.read(
    //   localeNameProvider,
    // );

    return AppListTileWidget(
      prefix: AppIconWidget(
        iconData: Icons.description_outlined,
        color: context.theme.colorScheme.primary,
        size: AppDimensions.iconSize22,
      ),
      title: context.localization.termsAndConditions,
      onTap: () async {
        // await AppLauncherUtils.launchInBrowser(
        //   generalSetting.termsAndConditions[localeName] ?? '',
        // );
        context.toAbout(
          type: SettingsAboutAppSectionEnum.termsConditionsText,
        );
      },
    );
  }
}