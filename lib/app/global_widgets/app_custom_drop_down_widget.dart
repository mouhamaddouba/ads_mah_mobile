import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_text_widget.dart';

class AppCustomDropDownWidget<T> extends StatefulWidget {
  final T? initialValue;
  final bool isEditingMode;
  final List<T> values;
  final List<String> valuesLocalizations;
  final ValueChanged<T>? onChanged;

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
  State<AppCustomDropDownWidget<T>> createState() => _AppCustomDropDownWidgetState();
}

class _AppCustomDropDownWidgetState<T> extends State<AppCustomDropDownWidget<T>> {
  T? selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue ?? widget.values.first;
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return DropdownButtonFormField<T>(
      borderRadius: BorderRadius.circular(
        AppDimensions.radius08,
      ),
      elevation: 4,
      value: selectedValue,
      isExpanded: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.fillingSecondary,
        enabledBorder: _getBorder(),
        border: _getBorder(),
        enabled: widget.isEditingMode,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding12,
          vertical: AppDimensions.marginOrPadding08,
        ),
      ),
      items: List.generate(
        widget.values.length,
        (
          index,
        ) {
          final value = widget.values[index];
          final localizedLabel = widget.valuesLocalizations[index];
          return DropdownMenuItem<T>(
            value: value,
            child: AppTextWidget(
              localizedLabel,
            ),
          );
        },
      ),
      onChanged: widget.isEditingMode
          ? (
              T? value,
            ) {
              setState(
                () => selectedValue = value,
              );
              widget.onChanged?.call(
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