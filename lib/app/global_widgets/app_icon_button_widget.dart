import 'dart:math' as Math;

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';

class AppIconButtonWidget extends StatelessWidget {
  final IconData iconData;
  final Color? color;
  final Color? backgroundColor;
  final Color? borderColor;
  final void Function()? onTap;
  final double iconSize;
  final double width;
  final double height;
  final double radius;
  final double borderWidth;
  final bool isCircular;
  final bool isWithBorder;

  const AppIconButtonWidget({
    super.key,
    required this.iconData,
    this.color,
    this.backgroundColor,
    this.borderColor,
    required this.onTap,
    this.iconSize = AppDimensions.iconSize24,
    this.width = AppDimensions.width40,
    this.height = AppDimensions.height40,
    this.radius = AppDimensions.radius08,
    this.borderWidth = AppDimensions.borderWidth,
    this.isCircular = false,
    this.isWithBorder = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SizedBox(
      height: height,
      width: width,
      child: Material(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            isCircular
                ? Math.min(
                    width,
                    height,
                  )
                : radius,
          ),
        ),
        color: backgroundColor ?? context.theme.colorScheme.surface,
        elevation: AppDimensions.appElevation,
        child: AppIconWidget(
          iconData: iconData,
          color: color ?? context.theme.colorScheme.primary,
          withBackground: true,
          backgroundColor: backgroundColor ?? context.theme.colorScheme.surface,
          backgroundRadius: isCircular
              ? Math.min(
                  width,
                  height,
                )
              : radius,
          backgroundSize: AppDimensions.iconSize24,
          onTap: onTap,
          size: iconSize,
          withBorder: isWithBorder,
          borderColor: borderColor ?? context.theme.colorScheme.onSurface,
          borderWidth: borderWidth,
        ),
      ),
    );
  }
}