import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AppLabelWidget extends StatelessWidget {
  final String label;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextStyle? textStyle;

  final bool isRequired;

  const AppLabelWidget({
    super.key,
    required this.label,
    this.textColor,
    this.fontSize,
    this.fontWeight = FontWeight.w400,
    this.textStyle,
    this.isRequired = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      label,
      fontSize: fontSize ?? context.theme.textTheme.labelMedium!.fontSize!,
      fontWeight: fontWeight,
      textColor: textColor ?? context.theme.textTheme.labelMedium!.color,
      textStyle: textStyle,
      children: isRequired
          ? [
              // Space
              const AppTextWidget(
                AppConstants.spaceText01,
              ),

              // Required
              const AppTextWidget(
                '*',
                textColor: AppColors.required,
              ),
            ]
          : null,
    );
  }
}
