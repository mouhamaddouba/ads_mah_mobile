import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';

class AppPinCodeWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool enabled;
  final bool closeKeyboardWhenCompleted;
  final int length;
  final double width;
  final double height;
  final TextInputType keyboardType;
  final TextStyle? style;
  final BoxDecoration? decoration;
  final TextDirection? textDirection;
  final TextCapitalization textCapitalization;
  final void Function(
    String value,
  )? onCompleted;
  final void Function(
    String value,
  )? onSubmitted;
  final void Function(
    String value,
  )? onChanged;

  const AppPinCodeWidget({
    super.key,
    required this.controller,
    this.enabled = true,
    this.closeKeyboardWhenCompleted = true,
    this.length = 6,
    this.width = AppDimensions.width50,
    this.height = AppDimensions.height60,
    this.keyboardType = TextInputType.number,
    this.style,
    this.decoration,
    this.textDirection,
    this.textCapitalization = TextCapitalization.none,
    this.onCompleted,
    this.onSubmitted,
    this.onChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final pinput = Pinput(
      controller: controller,
      enabled: enabled,
      length: length,
      defaultPinTheme: PinTheme(
        width: width,
        height: height,
        textStyle: style ??
            TextStyle(
              fontSize: AppDimensions.fontSize20,
              color: context.theme.textTheme.bodySmall!.color,
            ),
        decoration: decoration ??
            BoxDecoration(
              color: AppColors.fillingSecondary,
              // border: Border(
              //   bottom: BorderSide(
              //     width: 2,
              //     color: AppColors.gray00,
              //   ),
              // ),
              borderRadius: BorderRadiusDirectional.circular(
                AppDimensions.radius08,
              ),
            ),
      ),
      closeKeyboardWhenCompleted: closeKeyboardWhenCompleted,
      keyboardType: keyboardType,
      inputFormatters: keyboardType == TextInputType.number ? [FilteringTextInputFormatter.digitsOnly] : const [],
      onCompleted: onCompleted,
      onSubmitted: onSubmitted,
      onChanged: onChanged,
      textCapitalization: textCapitalization,
    );

    return textDirection != null
        ? Directionality(
            textDirection: textDirection!,
            child: pinput,
          )
        : pinput;
  }
}