import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AppCustomSelectableOptionsWidget<T> extends StatelessWidget {
  final Set<T> values;
  final Set<T> selectedValues;
  final List<String> valueTitles;
  final void Function(
    T value,
  )? onChanged;

  const AppCustomSelectableOptionsWidget({
    super.key,
    required this.values,
    required this.selectedValues,
    required this.valueTitles,
    this.onChanged,
  }) : assert(
          values.length == valueTitles.length,
          'Values must be the same length as their titles',
        );

  @override
  Widget build(
    BuildContext context,
  ) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: values.length,
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        final value = values.elementAt(
          index,
        );

        final isValueSelected = selectedValues.contains(
          value,
        );

        return Row(
          children: [
            // Icon input
            AppIconWidget(
              iconData: isValueSelected ? Icons.check_circle : Icons.circle_outlined,
              color: isValueSelected ? context.theme.primaryColor : AppColors.gray00,
              size: AppDimensions.iconSize20,
              onTap: () {
                onChanged?.call(
                  value,
                );
              },
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Title
            Expanded(
              child: AppTextWidget(
                valueTitles[index],
                maxLines: 1,
              ),
            ),
          ],
        ).addMargin(
          top: index == 0 ? AppDimensions.zero : AppDimensions.marginOrPadding10,
        );
      },
    );
  }
}