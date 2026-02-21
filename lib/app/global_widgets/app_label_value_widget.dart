import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'app_text_widget.dart';

class AppLabelValueWidget extends StatelessWidget {
  final String label;
  final Color? labelTextColor;
  final double? labelFontSize;
  final FontWeight? labelFontWeight;
  final TextStyle? labelTextStyle;

  final String? value;
  final Widget? valueWidget;
  final Color? valueColor;
  final double? valueFontSize;
  final FontWeight? valueFontWeight;
  final TextStyle? valueStyle;

  final String? description;
  final Widget? descriptionWidget;
  final Color? descriptionColor;
  final double? descriptionFontSize;
  final FontWeight? descriptionFontWeight;
  final TextStyle? descriptionStyle;

  final bool isVertical;
  final bool isSpaceBetween;

  final AlignmentGeometry? alignment;

  final bool isRequired;

  final EdgeInsetsGeometry? labelPadding;
  final EdgeInsetsGeometry? descriptionPadding;

  const AppLabelValueWidget({
    super.key,
    this.label = '',
    this.value,
    this.valueWidget,
    this.labelTextColor,
    this.labelFontSize,
    this.labelFontWeight = FontWeight.w400,
    this.labelTextStyle,
    this.valueColor,
    this.valueFontSize,
    this.valueFontWeight = FontWeight.w400,
    this.valueStyle,
    this.description,
    this.descriptionWidget,
    this.descriptionColor,
    this.descriptionFontSize,
    this.descriptionFontWeight,
    this.descriptionStyle,
    this.isVertical = true,
    this.isSpaceBetween = true,
    this.alignment,
    this.isRequired = false,
    this.labelPadding,
    this.descriptionPadding,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final content = [
      // Label
      if (label.isNotEmpty)
        Padding(
          padding: labelPadding ?? EdgeInsets.zero,
          child: AppLabelWidget(
            label: label.trim(),
            textColor: labelTextColor ?? context.theme.textTheme.labelLarge!.color,
            // textColor: labelTextColor ?? context.theme.colorScheme.primary,
            fontSize: labelFontSize ?? context.theme.textTheme.labelLarge!.fontSize,
            fontWeight: labelFontWeight ?? context.theme.textTheme.labelLarge!.fontWeight,
            textStyle: labelTextStyle,
            isRequired: isRequired,
          ),
        ),

      // Space
      // if (label.isNotEmpty && (value != null || valueWidget != null || description != null || descriptionWidget != null))
      //   SizedBox(
      //     height: isVertical ? AppDimensions.marginOrPadding04 : AppDimensions.zero,
      //     width: isVertical ? AppDimensions.zero : AppDimensions.textFieldLabelMargin,
      //   ),

      // Space
      if (value != null)
        const Gap(
          AppDimensions.marginOrPadding06,
        ),

      // Value
      if (value != null)
        AppTextWidget(
          value?.trim() ?? '',
          textColor: valueColor ?? context.theme.textTheme.bodyLarge!.color,
          fontSize: valueFontSize ?? context.theme.textTheme.bodyLarge!.fontSize,
          fontWeight: valueFontWeight ?? context.theme.textTheme.bodyLarge!.fontWeight,
          textStyle: valueStyle,
          textDirection: value!.textDirection,
        ),

      // Space
      if (valueWidget != null)
        const Gap(
          AppDimensions.marginOrPadding06,
        ),

      // ValueWidget
      if (valueWidget != null) valueWidget!,

      // Space
      if (description != null)
        const Gap(
          AppDimensions.marginOrPadding06,
        ),

      // Description
      if (description != null)
        Padding(
          padding: descriptionPadding ?? EdgeInsets.zero,
          child: AppLabelWidget(
            label: description?.trim() ?? '',
            textColor: descriptionColor ?? context.theme.textTheme.labelLarge!.color,
            fontSize: descriptionFontSize ?? context.theme.textTheme.labelLarge!.fontSize,
            fontWeight: descriptionFontWeight ?? context.theme.textTheme.labelLarge!.fontWeight,
            textStyle: descriptionStyle,
          ),
        ),

      // Space
      if (descriptionWidget != null)
        const Gap(
          AppDimensions.marginOrPadding06,
        ),

      // DescriptionWidget
      if (descriptionWidget != null) descriptionWidget!,
    ];

    return isVertical
        ? Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: content,
          )
        : Row(
            mainAxisAlignment: isSpaceBetween ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: content,
          );
  }
}
