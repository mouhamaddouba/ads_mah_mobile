import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import '../core/values/app_fonts.dart';
import 'app_icon_widget.dart';

class AppTextFieldWidget extends HookWidget {
  TextEditingController? textController;
  String text; // Initialized in build
  String? hintText; // Initialized in build
  final double? fontSize;
  final FontWeight? fontWeight;
  final int? maxLines;
  final int? maxLength;
  final int? minLines;

  final TextInputAction textInputAction;
  final void Function(
    String text,
  )? onFieldSubmitted;
  final void Function()? onTap;
  final List<String>? autofillHints;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool readOnly;
  final bool isEnabled;
  final bool enableSuggestions;
  final bool autocorrect;
  final FormFieldValidator<String>? validator;
  final TextAlign textAlign;
  final ValueChanged<String>? onChanged;
  List<TextInputFormatter>? inputFormatters;
  final bool focused;

  final Color? textColor;
  final Color? backgroundColor;
  final double radius;
  final FocusNode? focusNode;
  final TextDirection? textDirection;

  final Widget? suffixIcon;
  final void Function()? onSuffixIconTap;
  final IconData? suffixIconData;
  final String? suffixIconPath;
  final Color suffixIconColor;
  final Widget? prefixIcon;
  final void Function()? onPrefixIconTap;
  final IconData? prefixIconData;
  final String? prefixIconPath;
  final Color prefixIconColor;
  double horizontalPadding;
  double verticalPadding;
  final double? height;

  AppTextFieldWidget({
    super.key,
    this.textController,
    this.text = '',
    this.hintText = '',
    this.fontSize,
    this.fontWeight,
    this.maxLength,
    this.minLines = 1,
    this.maxLines,
    this.autofillHints,
    this.textInputAction = TextInputAction.next,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.readOnly = false,
    this.isEnabled = true,
    this.enableSuggestions = false,
    this.autocorrect = false,
    this.validator,
    this.textAlign = TextAlign.start,
    this.onChanged,
    this.inputFormatters,
    this.focused = false,
    this.textColor,
    this.backgroundColor,
    this.radius = AppDimensions.radius08,
    this.suffixIcon,
    this.onSuffixIconTap,
    this.suffixIconData,
    this.suffixIconPath,
    this.suffixIconColor = AppColors.iconLight,
    this.prefixIcon,
    this.onPrefixIconTap,
    this.prefixIconData,
    this.prefixIconPath,
    this.prefixIconColor = AppColors.iconLight,
    this.horizontalPadding = AppDimensions.marginOrPadding08,
    this.verticalPadding = AppDimensions.zero,
    this.height = AppDimensions.fieldHeight48,
    this.focusNode,
    this.onFieldSubmitted,
    this.onTap,
    this.textDirection,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    if (focusNode != null) {
      // useListenable(focusNode!);
    }
    final hasFocus = focusNode?.hasFocus ?? false;

    final textEditingController = textController ??
        useTextEditingController(
          text: text,
        );

    useEffect(
      () {
        if (text != textEditingController.text) {
          textEditingController.text = text;
        }

        return null;
      },
      [
        text,
      ],
    );

    hintText = hintText == null
        ? ''
        : hintText?.isEmpty == true
            ? context.localization.typeHere
            : hintText;

    const extraForCharsLengthValidation = 17.4;
    final calculatedHeight =
        height != null ? (height! + (maxLength == null ? 0.0 : extraForCharsLengthValidation)) : null;

    return SizedBox(
      height: (maxLines ?? 1) > 1 ? null : calculatedHeight,
      child: TextFormField(
        enableInteractiveSelection: true,
        onTap: onTap,
        textDirection: textDirection,
        focusNode: focusNode,
        textAlign: textAlign,
        obscureText: obscureText,
        readOnly: readOnly,
        enabled: isEnabled,
        enableSuggestions: enableSuggestions,
        autocorrect: autocorrect,
        textAlignVertical: TextAlignVertical.center,
        cursorColor: AppColors.onLight200,
        minLines: minLines,
        maxLines: maxLines,
        maxLength: maxLength,
        controller: textEditingController,
        onFieldSubmitted: onFieldSubmitted,
        autofillHints: autofillHints,
        textInputAction: textInputAction,
        keyboardType: keyboardType,
        onChanged: onChanged,
        inputFormatters: inputFormatters,
        style: TextStyle(
          fontSize: fontSize ?? context.theme.textTheme.bodyLarge!.fontSize!,
          color: isEnabled
              ? (textColor ?? context.theme.textTheme.bodyLarge!.color)
              : context.disabledColor,
          fontFamily: AppFonts.family,
        ),
        decoration: InputDecoration(
          hintText: isEnabled ? hintText : '',
          hintStyle: TextStyle(
            color: AppColors.gray02,
            fontSize: fontSize ?? context.theme.textTheme.bodyLarge!.fontSize!,
          ),
          enabled: isEnabled,
          filled: true,
          fillColor:
              isEnabled ? backgroundColor ?? AppColors.fillingSecondary : AppColors.fillingSecondary,
          contentPadding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: (minLines ?? 1) != 1 ? AppDimensions.marginOrPadding08 : verticalPadding,
          ),
          border: _getBorder(
            context: context,
            hasFocus: hasFocus,
          ),
          enabledBorder: _getBorder(
            context: context,
            hasFocus: hasFocus,
          ),
          focusedBorder: _getBorder(
            context: context,
            hasFocus: hasFocus,
          ),
          disabledBorder: _getBorder(
            context: context,
            hasFocus: hasFocus,
          ),
          prefixIcon: _getPrefixIconWidget(),
          suffixIcon: _getSuffixIconWidget(),
        ),
        validator: validator,
      ),
    );
  }

  InputBorder _getBorder({
    required BuildContext context,
    required bool hasFocus,
  }) {
    // return _getBorderUnderline(
    //   context: context,
    //   hasFocus: hasFocus,
    // );

    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        radius,
      ),
      borderSide: BorderSide(
        color: focused
            ? AppColors.required
            : isEnabled
                ? context.theme.colorScheme.surface
                : context.theme.colorScheme.surface,
        width: focused ? AppDimensions.borderWidth : AppDimensions.selectedBorderWidth,
      ),
    );
  }

  UnderlineInputBorder _getBorderUnderline({
    required BuildContext context,
    required bool hasFocus,
  }) {
    return UnderlineInputBorder(
      borderSide: BorderSide(
        color: hasFocus
            ? context.theme.colorScheme.primary
            : isEnabled
                ? AppColors.gray00
                : AppColors.gray00,
        width: hasFocus ? 2 : 2,
      ),
    );
  }

  Widget? _getSuffixIconWidget() {
    return suffixIconData != null || suffixIconPath != null
        ? AppIconWidget(
            onTap: onSuffixIconTap,
            iconData: suffixIconData,
            iconPath: suffixIconPath,
            color: AppColors.gray00,
          )
        : suffixIcon;
  }

  Widget? _getPrefixIconWidget() {
    return prefixIconData != null || prefixIconPath != null
        ? AppIconWidget(
            onTap: onPrefixIconTap,
            iconData: prefixIconData,
            iconPath: prefixIconPath,
            color: AppColors.gray00,
          )
        : prefixIcon;
  }
}