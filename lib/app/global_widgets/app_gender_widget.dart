import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../l10n/providers/locale_name_provider.dart';
import '../features/auth/domain/entities/auth_user_data.dart';
import '../features/profile/presentation/providers/profile_controller_provider.dart';
import '../features/settings/providers/settings_service_provider.dart';
import 'app_drop_down_widget.dart';
import 'app_icon_widget.dart';
import 'app_text_widget.dart';

import 'package:flutter/material.dart';
import 'package:collection/collection.dart';

enum GenderEnum {
  male(
    key: 'male',
  ),
  female(
    key: 'female',
  );

  final String key;

  const GenderEnum({
    required this.key,
  });
}

class AppGenderWidget extends StatefulWidget {
  final bool isEditingMode;
  final String initialGender;
  final ValueChanged<GenderEnum?>? onChanged;

  const AppGenderWidget({
    super.key,
    this.isEditingMode = true,
    this.initialGender = 'male',
    this.onChanged,
  });

  @override
  State<AppGenderWidget> createState() => _AppGenderWidgetState();
}

class _AppGenderWidgetState extends State<AppGenderWidget> {
  late GenderEnum? selectedGender;
  final genderList = GenderEnum.values;

  @override
  void initState() {
    super.initState();
    selectedGender = GenderEnum.values.byName(
      widget.initialGender!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentGender = genderList.firstWhereOrNull(
      (g) => g == selectedGender,
    );

    return DropdownButtonFormField<GenderEnum>(
      value: currentGender,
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
      items: genderList.map((gender) {
        return DropdownMenuItem<GenderEnum>(
          value: gender,
          child: AppTextWidget(gender == GenderEnum.male ? context.localization.male : context.localization.female),
        );
      }).toList(),
      onChanged: widget.isEditingMode
          ? (
              GenderEnum? value,
            ) {
              setState(
                () => selectedGender = value,
              );
              widget.onChanged?.call(
                value,
              );
            }
          : null,
    );
  }
}