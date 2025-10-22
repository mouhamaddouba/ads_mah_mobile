import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_personal_title_enum.dart';
import 'package:flutter/material.dart';
import 'app_text_widget.dart';

class AppGenderPickerWidget<GenderEnum extends Enum> extends StatefulWidget {
  final bool isEditingMode;
  final List<GenderEnum> genderEnumerations;
  final List<String> genderEnumerationsLocalizations;
  final ValueChanged<GenderEnum>? onChanged;

  const AppGenderPickerWidget({
    super.key,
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
  GenderEnum? selectedPersonalTitle;

  @override
  void initState() {
    super.initState();
    selectedPersonalTitle = widget.genderEnumerations.first;
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return DropdownButtonFormField<GenderEnum>(
      value: selectedPersonalTitle,
      isExpanded: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: context.theme.colorScheme.surface,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
          borderSide: BorderSide(
            color: context.theme.colorScheme.surface,
            width: AppDimensions.borderWidth,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
          borderSide: BorderSide(
            color: context.theme.colorScheme.surface,
            width: AppDimensions.borderWidth,
          ),
        ),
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
                () => selectedPersonalTitle = value,
              );
              widget.onChanged?.call(
                value!,
              );
            }
          : null,
    );
  }
}