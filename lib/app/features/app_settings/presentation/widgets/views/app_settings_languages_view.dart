import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/l10n/app_localization.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localization_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../global_widgets/app_list_tile_widget.dart';

class AppSettingsLanguagesView extends ConsumerWidget {
  const AppSettingsLanguagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppListTileWidget(
      prefix: AppIconWidget(
        iconData: Icons.language_rounded,
        color: context.theme.colorScheme.primary,
        size: AppDimensions.iconSize22,
      ),
      title: context.localization.language,
      isSingleRow: false,
      content: Container(
        margin: const EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding10,
          end: AppDimensions.marginOrPadding10,
        ),
        child: Column(
          children: [
            // First item
            AppListTileWidget(
              title: context.localization.arabic,
              radius: AppDimensions.radius05,
              isSingleRow: true,
              prefix: AppIconWidget(
                iconData: MdiIcons.abjadArabic,
                color: context.theme.colorScheme.primary,
                size: AppDimensions.iconSize22,
              ),
              background: context.theme.scaffoldBackgroundColor,
              suffix: Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef widgetRef,
                  Widget? child,
                ) {
                  final localeKey = widgetRef
                      .read(
                        appStorageProvider,
                      )
                      .read(
                        key: AppStorageKeys.localeKey,
                        defaultValue: AppLocalization.arabicLocale,
                      );

                  return localeKey == AppLocalization.arabicLocale
                      ? AppIconWidget(
                          iconData: Icons.check,
                          color: context.theme.colorScheme.primary,
                          size: AppDimensions.iconSize22,
                        )
                      : const SizedBox.shrink();
                },
              ),
              elevation: AppDimensions.zero,
              onTap: () {
                ref
                    .read(
                      appLocalizationProvider,
                    )
                    .changeLocale(
                      localeKey: AppLocalization.arabicLocale,
                    );
              },
            ),

            // Space
            const SizedBox(
              height: AppDimensions.height10,
            ),

            // Second item
            AppListTileWidget(
              title: context.localization.english,
              radius: AppDimensions.radius05,
              isSingleRow: true,
              prefix: AppIconWidget(
                iconData: MdiIcons.formatLetterCase,
                color: context.theme.colorScheme.primary,
                size: AppDimensions.iconSize22,
              ),
              onTap: () {
                ref
                    .read(
                      appLocalizationProvider,
                    )
                    .changeLocale(
                      localeKey: AppLocalization.englishLocale,
                    );
              },
              background: context.theme.scaffoldBackgroundColor,
              suffix: Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef widgetRef,
                  Widget? child,
                ) {
                  final localeKey = widgetRef
                      .read(
                        appStorageProvider,
                      )
                      .read(
                        key: AppStorageKeys.localeKey,
                        defaultValue: AppLocalization.arabicLocale,
                      );

                  return localeKey == AppLocalization.englishLocale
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
