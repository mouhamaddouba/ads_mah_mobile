import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_selectable_options_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_filter_controller_provider.dart';
import '../ads_filter_category_spec_options_header_widget.dart';

class AdsFilterSelectableCategorySpecOptionsView extends StatelessWidget {
  final SelectableCategorySpec spec;

  const AdsFilterSelectableCategorySpecOptionsView({
    super.key,
    required this.spec,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding10,
      ),
      child: ListView(
        children: [
          // Header
          AdsFilterCategorySpecOptionsHeaderWidget(
            title: spec.title ?? context.localization.categorySpec,
          ),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          // Input
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final selectableCategorySpecIdToValue = ref.watch(
                adsFilterControllerProvider.select(
                  (value) => value.data.selectableCategorySpecIdToValue,
                ),
              );

              final multipleCategorySpecIdToValues = ref.watch(
                adsFilterControllerProvider.select(
                  (value) => value.data.multipleCategorySpecIdToValues,
                ),
              );

              final selectedValue = selectableCategorySpecIdToValue[spec.id!];

              final dependencyValidValues = spec.dependencyOnValueValidValues(
                selectableCategorySpecIdToValue: selectableCategorySpecIdToValue,
                multipleCategorySpecIdToValues: multipleCategorySpecIdToValues,
              );

              return AppCustomSelectableOptionsWidget<SelectableCategorySpecValue>(
                values: dependencyValidValues.toSet(),
                selectedValues: {
                  if (selectedValue != null) selectedValue,
                },
                valueTitles: [
                  for (final value in dependencyValidValues) value.value!,
                ],
                onChanged: (
                  SelectableCategorySpecValue value,
                ) {
                  final controller = ref.read(
                    adsFilterControllerProvider.notifier,
                  );
                  controller.updateSelectableCategorySpecValue(
                    specId: spec.id!,
                    value: value,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}