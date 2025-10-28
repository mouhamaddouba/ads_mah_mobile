import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

import 'app_icon_widget.dart';
import 'app_text_widget.dart';

class AppGenderPickerWidget<GenderEnum extends Enum> extends StatefulWidget {
  final GenderEnum? initialGender;
  final bool isEditingMode;
  final List<GenderEnum> genderEnumerations;
  final List<String> genderEnumerationsLocalizations;
  final ValueChanged<GenderEnum>? onChanged;

  const AppGenderPickerWidget({
    super.key,
    this.initialGender,
    this.isEditingMode = true,
    required this.genderEnumerations,
    required this.genderEnumerationsLocalizations,
    this.onChanged,
  }) : assert(
          genderEnumerations.length == genderEnumerationsLocalizations.length,
          'Gender enumerations must be the same length as their localizations',
        );

  @override
  State<AppGenderPickerWidget<GenderEnum>> createState() => _AppGenderPickerWidgetState();
}

class _AppGenderPickerWidgetState<GenderEnum extends Enum> extends State<AppGenderPickerWidget<GenderEnum>> {
  GenderEnum? selectedGender;

  @override
  void initState() {
    super.initState();
    selectedGender = widget.initialGender ?? widget.genderEnumerations.first;
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return DropdownButtonFormField<GenderEnum>(
      value: selectedGender,
      isExpanded: true,
      icon: AppIconWidget(
        iconData: selectedGender == widget.genderEnumerations.first ? Icons.male : Icons.female,
        size: AppDimensions.fontSize20,
        color: widget.isEditingMode ? null : context.disabledColor,
      ),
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
        widget.genderEnumerations.length,
        (
          index,
        ) {
          final gender = widget.genderEnumerations[index];
          final localizedLabel = widget.genderEnumerationsLocalizations[index];
          return DropdownMenuItem<GenderEnum>(
            value: gender,
            child: AppTextWidget(
              localizedLabel,
            ),
          );
        },
      ),
      onChanged: widget.isEditingMode
          ? (
              GenderEnum? value,
            ) {
              setState(
                () => selectedGender = value,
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