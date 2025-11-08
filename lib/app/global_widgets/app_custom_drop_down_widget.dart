import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_text_widget.dart';

// class AppCustomDropDownWidget<T> extends StatefulWidget {
//   final T? initialValue;
//   final bool isEditingMode;
//   final List<T> values;
//   final List<String> valuesTitles;
//   final void Function(
//     T value,
//   )? onChanged;
//
//   const AppCustomDropDownWidget({
//     super.key,
//     this.initialValue,
//     this.isEditingMode = true,
//     required this.values,
//     required this.valuesTitles,
//     this.onChanged,
//   }) : assert(
//           values.length == valuesTitles.length,
//           'Values must be the same length as their titles',
//         );
//
//   @override
//   State<AppCustomDropDownWidget<T>> createState() => _AppCustomDropDownWidgetState<T>();
// }
//
// class _AppCustomDropDownWidgetState<T> extends State<AppCustomDropDownWidget<T>> {
//   late T _selectedValue;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _selectedValue = widget.initialValue ?? widget.values.first;
//   }
//
//   @override
//   void didUpdateWidget(
//     covariant AppCustomDropDownWidget<T> oldWidget,
//   ) {
//     super.didUpdateWidget(
//       oldWidget,
//     );
//
//     // Only reset if the list of values changes OR current value is invalid
//     if (!widget.values.contains(
//       _selectedValue,
//     )) {
//       _selectedValue = widget.initialValue ?? widget.values.first;
//     }
//   }
//
//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return DropdownButtonFormField<T>(
//       borderRadius: BorderRadius.circular(
//         AppDimensions.radius08,
//       ),
//       elevation: 4,
//       value: _selectedValue,
//       isExpanded: true,
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: AppColors.fillingSecondary,
//         enabledBorder: _getBorder(),
//         border: _getBorder(),
//         enabled: widget.isEditingMode,
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: AppDimensions.marginOrPadding12,
//           vertical: AppDimensions.marginOrPadding08,
//         ),
//       ),
//       items: List.generate(
//         widget.values.length,
//         (
//           index,
//         ) {
//           final value = widget.values[index];
//           final label = widget.valuesTitles[index];
//           return DropdownMenuItem<T>(
//             value: value,
//             child: AppTextWidget(
//               label,
//             ),
//           );
//         },
//       ),
//       onChanged: widget.isEditingMode
//           ? (
//               T? value,
//             ) {
//               if (value == null) return;
//               setState(
//                 () => _selectedValue = value,
//               );
//               widget.onChanged?.call(
//                 value,
//               );
//             }
//           : null,
//     );
//   }
//
//   InputBorder _getBorder() => OutlineInputBorder(
//         borderRadius: BorderRadius.circular(AppDimensions.radius08),
//         borderSide: BorderSide.none,
//       );
// }

class AppCustomDropDownWidget<T> extends StatelessWidget {
  final T? initialValue;
  final T? value;
  final bool isEditingMode;
  final List<T> values;
  final List<String> valuesTitles;
  final void Function(
    T value,
  )? onChanged;

  const AppCustomDropDownWidget({
    super.key,
    this.initialValue,
    this.value,
    this.isEditingMode = true,
    required this.values,
    required this.valuesTitles,
    this.onChanged,
  }) : assert(
          values.length == valuesTitles.length,
          'Values must be the same length as their titles',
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
      items: List.generate(
        values.length,
        (
          index,
        ) {
          final value = values[index];
          final localizedLabel = valuesTitles[index];
          return DropdownMenuItem<T>(
            value: value,
            child: AppTextWidget(
              localizedLabel,
              textColor: isEditingMode ? context.theme.textTheme.bodyMedium!.color : context.theme.disabledColor,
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