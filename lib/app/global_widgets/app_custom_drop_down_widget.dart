import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_text_widget.dart';

class AppCustomDropDownWidget<T> extends StatelessWidget {
  final T? initialValue;
  final bool isEditingMode;
  final List<T> values;
  final List<String> valuesLocalizations;
  final void Function(
    T value,
  )? onChanged;

  const AppCustomDropDownWidget({
    super.key,
    this.initialValue,
    this.isEditingMode = true,
    required this.values,
    required this.valuesLocalizations,
    this.onChanged,
  }) : assert(
          values.length == valuesLocalizations.length,
          'Values must be the same length as their localizations',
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
      value: initialValue ?? values.first,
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
      items: List.generate(
        values.length,
        (
          index,
        ) {
          final value = values[index];
          final localizedLabel = valuesLocalizations[index];
          return DropdownMenuItem<T>(
            value: value,
            child: AppTextWidget(
              localizedLabel,
            ),
          );
        },
      ),
      onChanged: isEditingMode
          ? (
              T? value,
            ) {
              onChanged?.call(
                value!,
              );
            }
          : null,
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