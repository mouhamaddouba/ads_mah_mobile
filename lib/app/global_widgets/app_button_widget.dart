import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import '../core/values/constants/app_constants.dart';
import 'app_ripple_widget.dart';
import 'app_text_widget.dart';

class AppButtonWidget extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight fontWeight;
  final double? width;
  final double? height;
  final double? radius;
  final Function()? onPressed;
  final Color? color;
  final Color? borderColor;
  final Color? textColor;
  final Color? disabledTextColor;
  final bool isBordered;
  final bool disabled;
  final Widget? icon;
  final Widget? afterTextIcon;
  final EdgeInsetsDirectional? padding;
  final Gradient? gradient;
  final bool isGradient;

  const AppButtonWidget({
    super.key,
    required this.text,
    this.fontSize,
    this.width,
    this.height,
    this.radius,
    this.fontWeight = FontWeight.w600,
    this.isBordered = false,
    required this.onPressed,
    this.color,
    this.borderColor,
    this.textColor,
    this.disabledTextColor,
    this.disabled = false,
    this.icon,
    this.afterTextIcon,
    this.padding = EdgeInsetsDirectional.zero,
    this.gradient,
    required this.isGradient,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppRippleWidget(
      onTap: disabled ? null : onPressed,
      highlightColor: AppColors.gray01.withOpacity(
        AppConstants.opacity_02,
      ),
      child: Ink(
        padding: padding,
        width: width,
        height: height ?? AppDimensions.fieldHeight48,
        decoration: BoxDecoration(
          border: Border.all(
            color: _getBorderColor(
              context: context,
            ),
            width: AppDimensions.borderWidth,
          ),
          color: _getColor(
            context: context,
          ),
          gradient: isGradient && !disabled && !isBordered
              ? LinearGradient(
                  colors: [
                    context.theme.colorScheme.primary,
                    AppColors.black00,
                  ],
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                )
              : null,
          borderRadius: BorderRadius.circular(
            radius ?? AppDimensions.radius08,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            icon != null ? icon! : const SizedBox.shrink(),

            // Space
            SizedBox(
              width: icon != null ? AppDimensions.marginOrPadding08 : AppDimensions.zero,
            ),

            // Text
            AppTextWidget(
              text,
              textColor: _getTextColor(
                context: context,
              ),
              fontSize: fontSize,
              fontWeight: fontWeight,
            ),

            // Space
            SizedBox(
              width: afterTextIcon != null ? AppDimensions.marginOrPadding08 : AppDimensions.zero,
            ),

            afterTextIcon != null ? afterTextIcon! : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  Color _getColor({
    required BuildContext context,
  }) {
    if (color != null) {
      return color!;
    }

    return disabled
        ? AppColors.onLight300
        : isBordered
            ? color ?? context.theme.scaffoldBackgroundColor
            : color ?? context.theme.colorScheme.primary;
  }

  Color _getBorderColor({
    required BuildContext context,
  }) {
    return disabled
        ? AppColors.disabled
        : isBordered
            ? borderColor ?? Colors.transparent
            : Colors.transparent;
  }

  Color _getTextColor({
    required BuildContext context,
  }) {
    if (disabled) {
      return disabledTextColor ?? context.theme.colorScheme.onPrimary;
    }

    return textColor ?? context.theme.colorScheme.onPrimary;
  }
}
