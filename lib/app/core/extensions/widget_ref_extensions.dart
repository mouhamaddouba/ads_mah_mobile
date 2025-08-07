import 'package:ads_mah_mobile/app/core/utils/app_alert_utils.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
}
