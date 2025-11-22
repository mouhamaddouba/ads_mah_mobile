import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';

abstract class AppAlertUtils {
  static void showToast(
    String message,
    BuildContext context, {
    bool isSuccess = false,
    bool isError = false,
    bool isFlexible = true,
    bool isExpanded = false,
    Color? backgroundColor,
    Color? textColor,
    int durationSeconds = 4,
    toastGravity = ToastGravity.BOTTOM,
  }) {
    FToast fToast;

    fToast = FToast();

    fToast.init(
      context,
    );

    if (isSuccess) {
      backgroundColor = AppColors.successLight;
    } else if (isError) {
      backgroundColor = AppColors.errorLight;
    } else {
      backgroundColor ??= context.theme.colorScheme.primary;
    }

    final withIcon = isSuccess || isError;

    final appTextWidget = AppTextWidget(
      message,
      textColor: textColor ?? context.theme.colorScheme.onPrimary,
      fontSize: AppDimensions.fontSize14,
      textAlign: TextAlign.center,
    );

    Widget toast = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding08,
        vertical: AppDimensions.marginOrPadding08,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
        color: backgroundColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.black03.applyOpacity(),
            offset: const Offset(
              2,
              2,
            ),
            spreadRadius: 1,
            blurRadius: 15,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon
          // if (withIcon)
          // AppIconWidget(
          //   iconData: isSuccess ? Icons.check_circle : Icons.error,
          //   color: AppColors.white01,
          //   size: AppDimensions.iconSize20,
          // ),

          // Logo
          // if (!withIcon)
          AppImageWidget(
            height: AppDimensions.height20,
            width: AppDimensions.width20,
            path: AppAssets.getInstance().logoWhite,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Text
          () {
            if (isExpanded) {
              return Expanded(
                child: appTextWidget,
              );
            }

            if (isFlexible) {
              return Flexible(
                child: appTextWidget,
              );
            }

            return appTextWidget;
          }()
        ],
      ),
    );

    fToast.showToast(
      child: toast,
      gravity: toastGravity,
      toastDuration: Duration(
        seconds: durationSeconds,
      ),
    );
  }
}