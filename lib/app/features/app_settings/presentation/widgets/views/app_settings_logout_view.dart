import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/providers/app_settings_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/routing/app_settings_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_list_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppSettingsLogoutView extends ConsumerWidget {
  const AppSettingsLogoutView({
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
      title: context.localization.logout,
      titleColor: isGuest ? context.theme.disabledColor : AppColors.red01,
      highlightColor: AppColors.red01.applyOpacity(),
      prefix: AppIconWidget(
        iconData: Icons.logout,
        color: isGuest ? context.theme.disabledColor : AppColors.red01,
        size: AppDimensions.iconSize22,
      ),
      onTap: isGuest
          ? null
          : () async {
              await context.showAlertDialog(
                message: context.localization.areYouSureToLogoutAllYourDataWillBeDeleted,
                dialogTypeEnum: DialogTypeEnum.warning,
                onOk: () {
                  context.pop();

                  final settingsController = ref.read(
                    appSettingsControllerProvider.notifier,
                  );

                  settingsController.logout(
                    onSuccess: () {
                      context.appSettingsToLogin();
                    },
                    onFailure: (
                      String message,
                    ) async {
                      await context.showAlertDialog(
                        message: message,
                        dialogTypeEnum: DialogTypeEnum.error,
                      );
                    },
                  );
                },
                onCancel: () {
                  context.pop();
                },
              );
            },
    );
  }
}
