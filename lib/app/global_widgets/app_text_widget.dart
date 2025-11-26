import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../core/values/app_dimensions.dart';
import 'app_ripple_widget.dart';

class AppTextWidget extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? letterSpacing;
  final TextAlign? textAlign;
  final List<AppTextWidget>? children;
  final Function()? onTap;
  final void Function()? onLongTap;
  final bool? isUnderlineShown;
  final bool? isLineThrough;
  final int? maxLines;
  final double? height;
  final TextDirection? textDirection;
  final TextStyle? childrenTextStyle;
  final bool applyChildrenTextStyle;
  final Color? onTapColor;
  final bool isChip;
  final bool withBackground;
  final Color? backgroundColor;
  final bool isCircularBackground;
  final double backgroundRadius;
  final double? backgroundHorizontalPadding;
  final double? backgroundVerticalPadding;
  final bool withBorder;
  final Color? borderColor;
  final double prefixSpace;
  final double suffixSpace;
  final Widget? prefix;
  final Widget? suffix;
  final void Function()? onWidgetTap;
  final bool isCenterVertical;
  final bool isExpanded;
  final bool isFlexible;

  final bool isAutoSized;

  const AppTextWidget(
    this.text, {
    super.key,
    this.textStyle,
    this.textColor,
    this.fontSize = AppDimensions.fontSize16,
    this.fontWeight = FontWeight.w400,
    this.letterSpacing = 0.0125,
    this.textAlign,
    this.children,
    this.isUnderlineShown,
    this.isLineThrough,
    this.onTap,
    this.maxLines,
    this.textDirection,
    this.height,
    this.childrenTextStyle,
    this.applyChildrenTextStyle = false,
    this.onTapColor,
    this.isChip = false,
    this.withBackground = false,
    this.backgroundColor,
    this.isCircularBackground = false,
    this.backgroundRadius = AppDimensions.radius08,
    this.backgroundHorizontalPadding,
    this.backgroundVerticalPadding,
    this.withBorder = false,
    this.borderColor,
    this.prefixSpace = AppDimensions.marginOrPadding06,
    this.suffixSpace = AppDimensions.marginOrPadding06,
    this.prefix,
    this.suffix,
    this.onWidgetTap,
    this.onLongTap,
    this.isCenterVertical = false,
    this.isAutoSized = false,
    this.isExpanded = true,
    this.isFlexible = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final isHeightFixed = maxLines != null && maxLines! > 1;

    var minHeight = height ?? AppDimensions.fieldHeight48;
    var horizontalPadding = backgroundHorizontalPadding ?? AppDimensions.marginOrPadding08;
    var verticalPadding = backgroundVerticalPadding ?? AppDimensions.zero;

    if (isChip) {
      minHeight = AppDimensions.zero;
      verticalPadding = AppDimensions.marginOrPadding04;
    }

    if (withBackground) {
      return AppRippleWidget(
        radius: backgroundRadius,
        onTap: onWidgetTap,
        onLongPress: onLongTap,
        highlightColor: onTapColor,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: minHeight,
          ),
          child: Ink(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            decoration: BoxDecoration(
              color: backgroundColor ?? context.theme.colorScheme.surfaceContainer,
              shape: isCircularBackground ? BoxShape.circle : BoxShape.rectangle,
              border: withBorder
                  ? Border.all(
                      color: borderColor ?? context.theme.colorScheme.primary,
                    )
                  : null,
              borderRadius: isCircularBackground
                  ? null
                  : BorderRadiusDirectional.all(
                      Radius.circular(
                        backgroundRadius,
                      ),
                    ),
            ),
            child: suffix != null || prefix != null
                ? _getTextWithIconWidget(
                    context: context,
                    isHeightFixed: isHeightFixed,
                  )
                : _getTextWidget(
                    context: context,
                    isHeightFixed: isHeightFixed,
                  ),
          ),
        ),
      );
    }

    return suffix != null || prefix != null
        ? _getTextWithIconWidget(
            context: context,
            isHeightFixed: isHeightFixed,
          )
        : _getTextWidget(
            context: context,
            isHeightFixed: isHeightFixed,
          );
  }

  Widget _getTextWidget({
    required BuildContext context,
    required bool isHeightFixed,
  }) {
    late Widget textWidget;

    if (isAutoSized) {
      textWidget = AutoSizeText(
        text,
        minFontSize: AppDimensions.minFontSize,
        maxFontSize: fontSize ?? AppDimensions.maxFontSize,
        style: textStyle ??
            _getTextStyle(
              context: context,
            ),
        maxLines: maxLines,
        overflow: TextOverflow.ellipsis,
      );
    } else {
      textWidget = Text.rich(
        TextSpan(
          text: text,
          children: (children ?? [])
              .map(
                (e) => TextSpan(
                  text: e.text,
                  style: applyChildrenTextStyle
                      ? childrenTextStyle
                      : _getTextStyle(
                          context: context,
                          appTextWidget: e,
                        ),
                  recognizer: TapGestureRecognizer()..onTap = e.onTap,
                ),
              )
              .toList(),
          recognizer: TapGestureRecognizer()..onTap = onTap,
        ),
        textDirection: textDirection,
        key: key,
        textAlign: textAlign,
        style: textStyle ??
            _getTextStyle(
              context: context,
            ),
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
      );
    }

    return isCenterVertical
        ? Align(
            alignment: AlignmentDirectional.centerStart,
            child: textWidget,
          )
        : textWidget;
  }

  Widget _getTextWithIconWidget({
    required BuildContext context,
    required bool isHeightFixed,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment:
          !isExpanded && !isFlexible ? MainAxisAlignment.start : MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Prefix Icon
        if (prefix != null)
          prefix!.addMargin(
            end: prefixSpace,
          ),

        // Text
        if (isExpanded && !isFlexible)
          Expanded(
            child: _getTextWidget(
              context: context,
              isHeightFixed: isHeightFixed,
            ),
          ),

        // Text
        if (isFlexible && !isExpanded)
          Flexible(
            fit: FlexFit.loose,
            child: _getTextWidget(
              context: context,
              isHeightFixed: isHeightFixed,
            ),
          ),

        // Text
        if (!isExpanded && !isFlexible || isExpanded && isFlexible)
          _getTextWidget(
            context: context,
            isHeightFixed: isHeightFixed,
          ),

        // Suffix Icon
        if (suffix != null)
          suffix!.addMargin(
            start: suffixSpace,
          ),
      ],
    );
  }

  TextStyle _getTextStyle({
    required BuildContext context,
    AppTextWidget? appTextWidget,
  }) {
    return TextStyle(
      color: appTextWidget?.textColor ?? textColor ?? context.theme.textTheme.bodyLarge!.color,
      fontSize: appTextWidget?.fontSize ?? fontSize ?? context.theme.textTheme.bodyLarge!.fontSize,
      fontWeight:
          appTextWidget?.fontWeight ?? fontWeight ?? context.theme.textTheme.bodyLarge!.fontWeight,
      letterSpacing: letterSpacing,
      fontFamily: AppFonts.family,
      decoration: appTextWidget?.isUnderlineShown ?? isUnderlineShown ?? false
          ? TextDecoration.underline
          : appTextWidget?.isLineThrough ?? isLineThrough ?? false
              ? TextDecoration.lineThrough
              : TextDecoration.none,
      decorationColor: appTextWidget?.textColor ?? textColor ?? context.theme.textTheme.bodyLarge!.color,
      decorationStyle: TextDecorationStyle.solid,
      decorationThickness: 2.0,
      height: 1.3,
      textBaseline: TextBaseline.alphabetic,
    );
  }
}