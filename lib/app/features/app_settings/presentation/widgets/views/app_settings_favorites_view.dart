import 'package:ads_mah_mobile/app/core/env/env_ui_configs.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/dashboard/core/enum/dashboard_page_enum.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import '../../providers/app_settings_controller_provider.dart';
import '../../routing/app_settings_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../global_widgets/app_list_tile_widget.dart';

class AppSettingsFavoritesView extends ConsumerWidget {
  const AppSettingsFavoritesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    if (!EnvUiConfigs.areFavoritesShown) {
      return SizedBox.shrink();
    }

    final isGuest = ref.watch(
      appSettingsControllerProvider.select(
        (value) => value.isGuest,
      ),
    );

    return AppListTileWidget(
      title: context.localization.favorites,
      titleColor: isGuest ? context.theme.disabledColor : null,
      prefix: AppIconWidget(
        iconData: Icons.favorite_border_rounded,
        color: isGuest ? context.theme.disabledColor : context.theme.colorScheme.primary,
        size: AppDimensions.iconSize22,
      ),
      onTap: isGuest
          ? null
          : () async {
              // context.appSettingsToFavorites();
              final controller = ref.read(
                dashboardControllerProvider.notifier,
              );
              controller.updateSelectedPageKey(
                value: DashboardPageEnum.favorites.key,
              );
            },
    ).addMargin(
      bottom: AppDimensions.marginOrPadding10,
    );
  }
}
