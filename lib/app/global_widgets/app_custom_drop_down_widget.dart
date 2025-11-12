import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_text_widget.dart';

class AppCustomDropDownWidget<T> extends StatelessWidget {
  final bool isMultipleSelect;
  final T? initialValue;
  final T? value;
  final bool isEditingMode;
  final bool isFirstItemChoose;
  final List<T> values;
  final List<T>? multipleSelectModeSelectedValues;
  final List<String> valuesTitles;
  final void Function(
    T value,
  )? onChanged;
  final void Function()? onClear;

  const AppCustomDropDownWidget({
    super.key,
    this.isMultipleSelect = false,
    this.initialValue,
    this.value,
    this.isEditingMode = true,
    this.isFirstItemChoose = false,
    required this.values,
    this.multipleSelectModeSelectedValues,
    required this.valuesTitles,
    this.onChanged,
    this.onClear,
  })  : assert(
          values.length == valuesTitles.length,
          'Values must be the same length as their titles',
        ),
        assert(
          !(isMultipleSelect == true && multipleSelectModeSelectedValues == null),
          'Multiple select mode needs selected values list',
        );

  @override
  Widget build(
    BuildContext context,
  ) {
    return DropdownButtonFormField<T>(
      borderRadius: BorderRadius.circular(
        AppDimensions.radius08,
      ),
      elevation: 4,
      // value: initialValue ?? values.first,
      value: value,
      isExpanded: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.fillingSecondary,
        enabledBorder: _getBorder(),
        border: _getBorder(),
        enabled: isEditingMode,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding12,
          vertical: AppDimensions.marginOrPadding08,
        ),
      ),
      selectedItemBuilder: !isMultipleSelect
          ? null
          : (
              BuildContext context,
            ) {
              final numberOfItemsSelected = multipleSelectModeSelectedValues!.length;
              final isAtLeastOneItemSelected = numberOfItemsSelected > 0;
              final isMoreThanOneItemSelected = numberOfItemsSelected > 1;

              return List.generate(
                values.length,
                (
                  index,
                ) =>
                    Row(
                  children: [
                    // Text
                    if (!isMoreThanOneItemSelected)
                      AppTextWidget(
                        valuesTitles[index],
                        textColor: !isEditingMode
                            ? context.theme.disabledColor
                            : index != 0
                                ? context.theme.textTheme.bodyMedium!.color
                                : (isFirstItemChoose
                                    ? AppColors.gray09
                                    : context.theme.textTheme.bodyMedium!.color),
                      ),
                    if (isMoreThanOneItemSelected)
                      AppTextWidget(
                        '${valuesTitles[values.indexOf(
                          multipleSelectModeSelectedValues!.first,
                        )]}  (+${(multipleSelectModeSelectedValues!.length - 1)})',
                        textColor: !isEditingMode
                            ? context.theme.disabledColor
                            : index != 0
                                ? context.theme.textTheme.bodyMedium!.color
                                : (isFirstItemChoose
                                    ? AppColors.gray09
                                    : context.theme.textTheme.bodyMedium!.color),
                      ),

                    // Spacer
                    const Spacer(),

                    // Clear button
                    if (isAtLeastOneItemSelected)
                      AppIconButtonWidget(
                        iconData: Icons.clear,
                        iconSize: AppDimensions.iconSize20,
                        width: AppDimensions.width20,
                        height: AppDimensions.height20,
                        backgroundColor: AppColors.transparent,
                        color: AppColors.gray00,
                        onTap: () => onClear?.call(),
                      ).addMargin(
                        end: AppDimensions.marginOrPadding10,
                      ),
                  ],
                ),
              );
            },
      items: List.generate(
        values.length,
        (
          index,
        ) {
          final value = values[index];
          final title = valuesTitles[index];

          final textWidget = AppTextWidget(
            title,
            textColor: !isEditingMode
                ? context.theme.disabledColor
                : index != 0
                    ? context.theme.textTheme.bodyMedium!.color
                    : (isFirstItemChoose ? AppColors.gray09 : context.theme.textTheme.bodyMedium!.color),
          );

          final valueIsSelected = !isMultipleSelect
              ? false
              : multipleSelectModeSelectedValues!.contains(
                  value,
                );

          return DropdownMenuItem<T>(
            value: value,
            child: !isMultipleSelect
                ? textWidget
                : Row(
                    children: [
                      // Text
                      textWidget,

                      // Spacer
                      if (index != 0) const Spacer(),

                      // Selected/unselected icon
                      if (index != 0)
                        AppIconWidget(
                          iconData: valueIsSelected ? Icons.check_circle : Icons.circle_outlined,
                          size: AppDimensions.iconSize20,
                          color: valueIsSelected ? context.theme.primaryColor : AppColors.gray00,
                        ),
                    ],
                  ),
          );
        },
      ),
      onChanged: !isEditingMode
          ? null
          : (
              T? value,
            ) {
              onChanged?.call(
                value!,
              );
            },
    );
  }

  InputBorder _getBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppDimensions.radius08,
      ),
      borderSide: BorderSide.none,
    );
  }
}