import 'package:ads_mah_mobile/app/core/utils/app_alert_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_blocking_loading_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:ads_mah_mobile/l10n/localizations/app_localizations.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension WidgetRefExtensions on WidgetRef {
  void showToast(
    String message,
    BuildContext context, {
    bool isSuccess = false,
    bool isError = false,
    Color? backgroundColor,
    int durationSeconds = 4,
    toastGravity = ToastGravity.BOTTOM,
  }) {
    AppAlertUtils.showToast(
      message,
      context,
      isSuccess: isSuccess,
      isError: isError,
      backgroundColor: backgroundColor,
      durationSeconds: durationSeconds,
      toastGravity: toastGravity,
    );
  }

  Future<void> showLoading(
    Future<void> Function() future, {
    String? title,
    String? description,
  }) async {
    read(
      appBlockingLoadingStateProvider.notifier,
    ).state = AppBlockingLoadingState(
      isLoading: true,
      title: title,
      description: description,
    );

    try {
      await future();
    } finally {
      read(
        appBlockingLoadingStateProvider.notifier,
      ).state = AppBlockingLoadingState(
        isLoading: false,
      );
    }
  }

  GoRouter get router => read(
        goRouterProvider,
      );

  AppLocalizations get localizations => read(
        appLocalizationsProvider,
      );
}
