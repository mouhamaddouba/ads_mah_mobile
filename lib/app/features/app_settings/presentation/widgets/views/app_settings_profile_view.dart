import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/providers/app_settings_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/routing/app_settings_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_list_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppSettingsProfileView extends ConsumerWidget {
  const AppSettingsProfileView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isGuest = ref.watch(
      appSettingsControllerProvider.select(
        (value) => value.isGuest,
      ),
    );

    return AppListTileWidget(
      title: context.localization.myProfile,
      titleColor: isGuest ? context.theme.disabledColor : null,
      prefix: AppIconWidget(
        iconData: Icons.person_2_outlined,
        color: isGuest ? context.theme.disabledColor : context.theme.colorScheme.primary,
        size: AppDimensions.iconSize22,
      ),
      onTap: isGuest
          ? null
          : () async {
              context.appSettingsToProfile();
            },
    );
  }
}