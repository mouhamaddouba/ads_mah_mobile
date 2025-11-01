import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../routing/app_router_provider.dart';
import 'app_default_dialog_widget.dart';

class AppBackWidget extends ConsumerWidget {
  final bool isConfirmDialogShown;
  final Future<void> Function()? onOk;
  final Future<void> Function()? onCancel;
  final Function()? onClose;
  final Future<void> Function()? onTap;
  final String? textConfirm;
  final String? textCancel;
  final Color? backgroundColor;
  final Color? color;

  const AppBackWidget({
    super.key,
    this.isConfirmDialogShown = false,
    this.onOk,
    this.onCancel,
    this.onClose,
    this.onTap,
    this.textConfirm,
    this.textCancel,
    this.backgroundColor,
    this.color,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final localization = ref.read(
      appLocalizationsProvider,
    );

    final isDark = ref.watch(
      isDarkModeProvider,
    );

    return AppIconButtonWidget(
      iconData: Icons.arrow_back_ios_rounded,
      iconSize: AppDimensions.iconSize16,
      // backgroundColor: backgroundColor ?? context.theme.scaffoldBackgroundColor,
      color: color ?? (isDark ? context.theme.colorScheme.primary : context.theme.colorScheme.primary),
      onTap: () async {
        if (isConfirmDialogShown) {
          context.showAlertDialog(
            title: localization.question,
            dialogTypeEnum: DialogTypeEnum.question,
            message: localization.doYouWantToBackAllDataWillBeRemoved,
            textOk: textConfirm ?? localization.ok,
            onOk: () async {
              _back(
                ref: ref,
              );

              if (onOk != null) {
                onOk!();
              }

              _back(
                ref: ref,
              );
            },
            onClose: onClose != null ? onClose!() : null,
            textCancel: textCancel ?? localization.cancel,
            onCancel: () async {
              _back(
                ref: ref,
              );

              if (onCancel != null) {
                onCancel!();
              }
            },
          );
        } else {
          if (onTap != null) {
            onTap!();

            return;
          }

          _back(
            ref: ref,
          );
        }
      },
    );
  }

  void _back({
    required WidgetRef ref,
  }) {
    ref
        .read(
          goRouterProvider,
        )
        .pop();
  }
}