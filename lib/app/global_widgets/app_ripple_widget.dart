import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_dimensions.dart';
import '../core/values/constants/app_constants.dart';

class AppRippleWidget extends StatelessWidget {
  final void Function()? onTap;
  final void Function()? onLongPress;
  final void Function()? onDoubleTap;
  final Widget child;
  final double? radius;
  final BorderRadius? borderRadius;
  final Color? color;
  final Color? highlightColor;

  const AppRippleWidget({
    super.key,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
    required this.child,
    this.radius = AppDimensions.radius08,
    this.borderRadius,
    this.color,
    this.highlightColor,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Material(
      color: color ?? Colors.transparent,
      child: InkWell(
        radius: radius,
        borderRadius: borderRadius ??
            BorderRadius.all(
              Radius.circular(
                radius ?? AppDimensions.zero,
              ),
            ),
        onTap: onTap,
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        highlightColor: highlightColor ??
            context.theme.colorScheme.primary.applyOpacity(
              value: AppConstants.opacity_03,
            ),
        child: child,
      ),
    );
  }
}
