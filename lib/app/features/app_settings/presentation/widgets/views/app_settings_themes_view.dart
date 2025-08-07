import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/themes/app_themes.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/app_themes_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../global_widgets/app_list_tile_widget.dart';

class AppSettingsThemesView extends ConsumerWidget {
  const AppSettingsThemesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppListTileWidget(
      prefix: AppIconWidget(
        iconData: MdiIcons.themeLightDark,
        color: context.theme.colorScheme.primary,
        size: AppDimensions.iconSize22,
      ),
      title: context.localization.theme,
      isSingleRow: false,
      background: context.theme.colorScheme.surface,
      content: Container(
        margin: const EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding10,
          end: AppDimensions.marginOrPadding10,
        ),
        child: Column(
          children: [
            // First item
            AppListTileWidget(
              title: context.localization.light,
              radius: AppDimensions.radius05,
              isSingleRow: true,
              prefix: AppIconWidget(
                iconData: Icons.light_mode,
                color: context.theme.colorScheme.primary,
                size: AppDimensions.iconSize22,
              ),
              onTap: () {
                ref
                    .read(
                      appThemesProvider,
                    )
                    .changeTheme(
                      themeName: AppThemesKeys.theme01,
                      themeMode: ThemeMode.light,
                    );
              },
              background: context.theme.scaffoldBackgroundColor,
              suffix: Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef widgetRef,
                  Widget? child,
                ) {
                  final isDarkMode = widgetRef
                      .watch(
                        appStorageProvider,
                      )
                      .read<bool>(
                        key: AppStorageKeys.isDarkMode,
                        defaultValue: false,
                      );

                  return !isDarkMode
                      ? AppIconWidget(
                          iconData: Icons.check,
                          color: context.theme.colorScheme.primary,
                          size: AppDimensions.iconSize22,
                        )
                      : const SizedBox.shrink();
                },
              ),
              elevation: AppDimensions.zero,
            ),

            // Space
            const SizedBox(
              height: AppDimensions.height10,
            ),

            // Second item
            AppListTileWidget(
              title: context.localization.dark,
              isSingleRow: true,
              radius: AppDimensions.radius05,
              prefix: AppIconWidget(
                iconData: Icons.dark_mode_outlined,
                color: context.theme.colorScheme.primary,
                size: AppDimensions.iconSize22,
              ),
              onTap: () {
                ref
                    .read(
                      appThemesProvider,
                    )
                    .changeTheme(
                      themeName: AppThemesKeys.theme01,
                      themeMode: ThemeMode.dark,
                    );
              },
              background: context.theme.scaffoldBackgroundColor,
              suffix: Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef widgetRef,
                  Widget? child,
                ) {
                  final isDarkMode = widgetRef
                      .watch(
                        appStorageProvider,
                      )
                      .read<bool>(
                        key: AppStorageKeys.isDarkMode,
                        defaultValue: false,
                      );

                  return isDarkMode
                      ? AppIconWidget(
                          iconData: Icons.check,
                          color: context.theme.colorScheme.primary,
                          size: AppDimensions.iconSize22,
                        )
                      : const SizedBox.shrink();
                },
              ),
              elevation: AppDimensions.zero,
            ),
          ],
        ),
      ),
    );
  }
}
