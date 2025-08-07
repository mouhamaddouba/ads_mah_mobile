import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_image_widget.dart';
import 'app_ripple_widget.dart';

class AppIconWidget extends StatelessWidget {
  final IconData? iconData;
  final String? iconPath;
  final Function()? onTap;
  final double size;
  final Color? color;
  final bool ignoreColor;
  final bool withBackground;
  final double backgroundSize;
  final double? backgroundRadius;
  final Color backgroundColor;
  final double backgroundPadding;
  final bool withBorder;
  final Color borderColor;
  final double borderWidth;
  final bool enableBackgroundColor;

  const AppIconWidget({
    super.key,
    this.iconData,
    this.iconPath,
    this.onTap,
    this.size = AppDimensions.iconSize24,
    this.color,
    this.ignoreColor = false,
    this.withBackground = false,
    this.backgroundSize = AppDimensions.iconSize24,
    this.backgroundRadius,
    this.backgroundColor = AppColors.iconBackgroundLight,
    this.backgroundPadding = AppDimensions.zero,
    this.withBorder = false,
    this.borderColor = AppColors.iconBackgroundLight,
    this.borderWidth = AppDimensions.borderWidth,
    this.enableBackgroundColor = true,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppRippleWidget(
      radius: backgroundRadius ?? backgroundSize,
      onTap: onTap,
      child: withBackground
          ? Ink(
              width: backgroundSize,
              height: backgroundSize,
              padding: EdgeInsets.all(
                backgroundPadding,
              ),
              decoration: BoxDecoration(
                color: enableBackgroundColor ? backgroundColor : null,
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    backgroundRadius ?? backgroundSize,
                  ),
                ),
                border: withBorder
                    ? Border.all(
                        color: borderColor, // Border color
                        width: borderWidth, // Border width
                      )
                    : null,
              ),
              child: _getIconWidget(
                context: context,
              ),
            )
          : _getIconWidget(
              context: context,
            ),
    );
  }

  Widget _getIconWidget({
    required BuildContext context,
  }) {
    return iconData != null
        ? Icon(
            iconData,
            size: size,
            color: color ?? context.theme.iconTheme.color,
          )
        : AppImageWidget(
            path: iconPath,
            width: size,
            height: size,
            color: ignoreColor ? null : color ?? context.theme.iconTheme.color,
          );
  }
}
