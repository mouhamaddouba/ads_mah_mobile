import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AppMenuItemWidget {
  static PopupMenuItem build({
    required String text,
    void Function()? onTap,
    String? leadingText,
    Color? textColor,
    FontWeight fontWeight = FontWeight.w400,
    double fontSize = AppDimensions.fontSize16,
    IconData? suffixIconData,
    IconData? iconData,
    String? iconPath,
    double size = AppDimensions.iconSize18,
    Color iconColor = AppColors.iconLight,
    Color suffixIconColor = AppColors.green01,
    required dynamic value,
  }) {
    return PopupMenuItem(
      value: value,
      onTap: onTap,
      child: Row(
        children: [
          // Icon
          iconPath != null
              ? AppImageWidget(
                  path: iconPath,
                  color: iconColor,
                  width: size,
                  height: size,
                )
              : iconData != null
                  ? AppIconWidget(
                      iconData: iconData,
                      color: iconColor,
                      size: size,
                    )
                  : leadingText != null
                      ? AppTextWidget(
                          leadingText,
                          textColor: textColor,
                          fontSize: fontSize,
                          textAlign: TextAlign.start,
                          fontWeight: fontWeight,
                          maxLines: 1,
                        )
                      : const SizedBox.shrink(),

          // Space
          const SizedBox(
            width: AppDimensions.marginOrPadding10,
          ),

          // Text
          AppTextWidget(
            text,
            textColor: textColor,
            fontSize: AppDimensions.fontSize12,
            textAlign: TextAlign.start,
            fontWeight: fontWeight,
            maxLines: 1,
          ),

          // Space
          if (suffixIconData != null)
            const SizedBox(
              width: AppDimensions.marginOrPadding10,
            ),

          if (suffixIconData != null)
            AppIconWidget(
              iconData: suffixIconData,
              color: suffixIconColor,
              size: size,
            )
        ],
      ),
    );
  }
}
