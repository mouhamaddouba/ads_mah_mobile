import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/localizations/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../utils/app_alert_utils.dart';

extension ContextExtensions on BuildContext {
  ThemeData get theme =>
      Theme.of(
        this,
      );

  Color get disabledColor => theme.textTheme.bodySmall!.color!;

  double get height =>
      MediaQuery
          .sizeOf(
        this,
      )
          .height;

  double get width =>
      MediaQuery
          .sizeOf(
        this,
      )
          .width;

  double get paddingTop =>
      MediaQuery
          .viewInsetsOf(
        this,
      )
          .top;

  double get paddingBottom =>
      MediaQuery
          .viewInsetsOf(
        this,
      )
          .bottom;

  AppLocalizations get localization =>
      AppLocalizations.of(
        this,
      );

  Color get backgroundForSplashAndAuthPages =>
      Theme
          .of(
        this,
      )
          .colorScheme
          .surface;

  Color get textColorForSplashAndAuthPages =>
      Theme
          .of(
        this,
      )
          .colorScheme
          .primary;

  void openDrawer() =>
      Scaffold.of(
        this,
      ).openDrawer();

  void closeDrawer() =>
      Scaffold.of(
        this,
      ).closeDrawer();

  void openEndDrawer() =>
      Scaffold.of(
        this,
      ).openEndDrawer();

  void closeEndDrawer() =>
      Scaffold.of(
        this,
      ).closeEndDrawer();

  Future<T?> showAppModalBottomSheet<T>({
    required Widget widget,
    String? barrierLabel,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    Color? barrierColor,
    bool isScrollControlled = true,
    bool useRootNavigator = false,
    bool isDismissible = true,
    bool enableDrag = true,
    bool? showDragHandle,
    bool useSafeArea = false,
    RouteSettings? routeSettings,
    AnimationController? transitionAnimationController,
    Offset? anchorPoint,
  }) {
    return showModalBottomSheet(
      context: this,
      builder: (BuildContext context) {
        return widget;
      },
      backgroundColor: Colors.transparent,
      barrierLabel: barrierLabel,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      barrierColor: barrierColor,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      anchorPoint: anchorPoint,
    );
  }

  PersistentBottomSheetController showAppBottomSheet<T>({
    required Widget widget,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    bool? enableDrag,
    AnimationController? transitionAnimationController,
  }) {
    return showBottomSheet(
      context: this,
      builder: (BuildContext context) {
        return widget;
      },
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      enableDrag: enableDrag,
      transitionAnimationController: transitionAnimationController,
    );
  }

  Future<T?> showAlertDialog<T>({
    String? title,
    String message = '',
    Widget? icon,
    DialogTypeEnum dialogTypeEnum = DialogTypeEnum.primary,
    String? textOk,
    String? textCancel,
    Widget? content,
    List<AppButtonWidget> actionButtons = const [],
    Function()? onOk,
    Function()? onCancel,
    Function()? onClose,
    bool barrierDismissible = false,
  }) {
    return showDialog(
      context: this,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) {
        if (title == null) {
          if (dialogTypeEnum == DialogTypeEnum.warning) {
            title = localization.alertWarning;
          }

          if (dialogTypeEnum == DialogTypeEnum.error) {
            title = localization.alertError;
          }

          if (dialogTypeEnum == DialogTypeEnum.success) {
            title = localization.alertSuccess;
          }

          if (dialogTypeEnum == DialogTypeEnum.question) {
            title = localization.alertQuestion;
          }
        }

        return AppDefaultDialogWidget(
          title: title ?? localization.alertWarning,
          message: message,
          icon: icon,
          dialogTypeEnum: dialogTypeEnum,
          textOk: textOk,
          textCancel: textCancel,
          content: content,
          actionButtons: actionButtons,
          onClose: onClose,
          onOk: onOk,
          onCancel: onCancel,
        );
      },
    );
  }

  void showToast(String message, {
    bool isSuccess = false,
    bool isError = false,
    bool isFlexible = true,
    bool isExpanded = false,
    Color? backgroundColor,
    Color? textColor,
    int durationSeconds = 4,
    toastGravity = ToastGravity.BOTTOM,
  }) {
    AppAlertUtils.showToast(
      message,
      this,
      isSuccess: isSuccess,
      isError: isError,
      isFlexible: isFlexible,
      isExpanded: isExpanded,
      backgroundColor: backgroundColor ?? theme.scaffoldBackgroundColor,
      textColor: textColor ?? theme.textTheme.bodySmall!.color,
      durationSeconds: durationSeconds,
      toastGravity: toastGravity,
    );
  }
}