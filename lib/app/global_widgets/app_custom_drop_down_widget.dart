import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_text_widget.dart';

class AppCustomDropDownWidget<T> extends StatefulWidget {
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
  State<AppCustomDropDownWidget<T>> createState() => _AppCustomDropDownWidgetState<T>();
}

class _AppCustomDropDownWidgetState<T> extends State<AppCustomDropDownWidget<T>> {
  T? _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value ?? widget.initialValue;
  }

  @override
  void didUpdateWidget(covariant AppCustomDropDownWidget<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _currentValue = widget.value;
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    if (widget.isMultipleSelect) {
      return _buildMultiSelect(
        context,
      );
    }

    return _buildSingleSelect(
      context,
    );
  }

  Widget _buildSingleSelect(
    BuildContext context,
  ) {
    return DropdownButtonFormField<T>(
      borderRadius: BorderRadius.circular(
        AppDimensions.radius08,
      ),
      elevation: 4,
      value: _currentValue,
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
      selectedItemBuilder: (context) {
        return widget.values.map(
          (value) {
            final index = widget.values.indexOf(value);
            final title = widget.valuesTitles[index];

            return AppTextWidget(
              title,
              maxLines: 1,
              textColor: !widget.isEditingMode
                  ? context.theme.disabledColor
                  : (index == 0 && widget.isFirstItemChoose)
                      ? AppColors.gray09
                      : context.theme.textTheme.bodyMedium!.color,
            );
          },
        ).toList();
      },
      items: _dropdownItems(
        context,
      ),
      onChanged: !widget.isEditingMode
          ? null
          : (
              T? value,
            ) {
              if (value == null) {
                return;
              }

              setState(() {
                _currentValue = value;
              });

              widget.onChanged?.call(
                value,
              );
            },
    );
  }

  Widget _buildMultiSelect(
    BuildContext context,
  ) {
    return MenuAnchor(
      builder: (
        context,
        controller,
        child,
      ) {
        return InkWell(
          onTap: !widget.isEditingMode
              ? null
              : () {
                  if (controller.isOpen) {
                    controller.close();
                    return;
                  }

                  controller.open();
                },
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
          child: InputDecorator(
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
            child: Row(
              children: [
                Expanded(
                  child: _buildMultiSelectSummaryText(
                    context,
                  ),
                ),
                if (_hasAnyMultiSelected())
                  AppIconButtonWidget(
                    iconData: Icons.clear,
                    iconSize: AppDimensions.iconSize20,
                    width: AppDimensions.width20,
                    height: AppDimensions.height20,
                    backgroundColor: AppColors.transparent,
                    color: AppColors.gray00,
                    onTap: () => widget.onClear?.call(),
                  ).addMargin(
                    end: AppDimensions.marginOrPadding10,
                  ),
                Icon(
                  controller.isOpen ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                  color: widget.isEditingMode ? AppColors.gray00 : context.theme.disabledColor,
                ),
              ],
            ),
          ),
        );
      },
      menuChildren: _multiSelectMenuChildren(
        context,
      ),
    );
  }

  Widget _buildMultiSelectSummaryText(
    BuildContext context,
  ) {
    final selected = widget.multipleSelectModeSelectedValues!;
    final isAtLeastOneItemSelected = selected.isNotEmpty;
    final isMoreThanOneItemSelected = selected.length > 1;

    final Color textColor = !widget.isEditingMode
        ? context.theme.disabledColor
        : widget.isFirstItemChoose
            ? AppColors.gray09
            : context.theme.textTheme.bodyMedium!.color!;

    if (!isAtLeastOneItemSelected) {
      return AppTextWidget(
        widget.valuesTitles.first,
        textColor: textColor,
      );
    }

    if (!isMoreThanOneItemSelected) {
      final firstSelectedIndex = widget.values.indexOf(
        selected.first,
      );

      return AppTextWidget(
        widget.valuesTitles[firstSelectedIndex],
        textColor: context.theme.textTheme.bodyMedium!.color,
      );
    }

    final firstSelectedIndex = widget.values.indexOf(
      selected.first,
    );

    return AppTextWidget(
      '${widget.valuesTitles[firstSelectedIndex]}  (+${selected.length - 1})',
      textColor: context.theme.textTheme.bodyMedium!.color,
    );
  }

  List<Widget> _multiSelectMenuChildren(
    BuildContext context,
  ) {
    return List.generate(
      widget.values.length,
      (
        index,
      ) {
        final value = widget.values[index];
        final title = widget.valuesTitles[index];

        final valueIsSelected = widget.multipleSelectModeSelectedValues!.contains(
          value,
        );

        final textWidget = AppTextWidget(
          title,
          textColor: !widget.isEditingMode
              ? context.theme.disabledColor
              : index != 0
                  ? context.theme.textTheme.bodyMedium!.color
                  : (widget.isFirstItemChoose ? AppColors.gray09 : context.theme.textTheme.bodyMedium!.color),
        );

        return MenuItemButton(
          closeOnActivate: false,
          onPressed: !widget.isEditingMode
              ? null
              : () {
                  widget.onChanged?.call(
                    value,
                  );

                  setState(
                    () {},
                  );
                },
          child: Row(
            children: [
              textWidget,
              if (index != 0) const Spacer(),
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
    );
  }

  List<DropdownMenuItem<T>> _dropdownItems(
    BuildContext context,
  ) {
    // Calculate selected index once to ensure consistency with DropdownButton's selection logic
    final selectedIndex = _currentValue != null ? widget.values.indexOf(_currentValue as T) : -1;

    return List.generate(
      widget.values.length,
      (
        index,
      ) {
        final value = widget.values[index];
        final title = widget.valuesTitles[index];

        // Use index comparison for robust selection state
        final isSelected = index == selectedIndex;

        final textWidget = AppTextWidget(
          title,
          textColor: !widget.isEditingMode
              ? context.theme.disabledColor
              : isSelected
                  ? context.theme.colorScheme.onPrimary
                  : (index == 0 && widget.isFirstItemChoose)
                      ? AppColors.gray09
                      : context.theme.textTheme.bodyMedium!.color,
        );

        return DropdownMenuItem<T>(
          value: value,
          child: textWidget,
        );
      },
    );
  }

  bool _hasAnyMultiSelected() {
    return widget.multipleSelectModeSelectedValues!.isNotEmpty;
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
