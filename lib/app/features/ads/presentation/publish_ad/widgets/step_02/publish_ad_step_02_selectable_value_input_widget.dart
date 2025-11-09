import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/publish_ad_controller_provider.dart';

class PublishAdStep02SelectableCategorySpecInputWidget extends HookConsumerWidget {
  final SelectableCategorySpec spec;

  const PublishAdStep02SelectableCategorySpecInputWidget({
    super.key,
    required this.spec,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final inputtedCategorySpecIdToValue = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.inputtedCategorySpecIdToValue,
      ),
    );

    final dependencyOnValueValidValues = [
      ...spec.values,
    ]..removeWhere(
        (
          SelectableCategorySpecValue value,
        ) {
          final parentDependencySpecId = spec.parentDependencyCategorySpecId;
          final isNoDependencySpec = parentDependencySpecId == null;
          if (isNoDependencySpec) {
            return false;
          }

          final parentDependencyValue = value.parentDependencySelectableCategorySpecValue;
          final isNoDependencyValue = parentDependencyValue == null;
          if (isNoDependencyValue) {
            return false;
          }

          final parentDependencySpecValue = inputtedCategorySpecIdToValue[parentDependencySpecId];
          final isParentDependencySpecValueNotSelected = parentDependencySpecValue == null;
          if (isParentDependencySpecValueNotSelected) {
            return false;
          }

          final parentDependencySpecSelectedValue = inputtedCategorySpecIdToValue[parentDependencySpecId] as SelectableCategorySpecValue;

          return parentDependencySpecSelectedValue.value != value.parentDependencySelectableCategorySpecValue;
        },
      );

    final valuesWithChooseSpec = <SelectableCategorySpecValue>[
      SelectableCategorySpecValue.chooseSelectableCategorySpecValueObj(
        title: '${context.localization.choose} ${spec.title}${spec.isMultiple ? ' (${context.localization.multiple})' : ''}',
      ),
      ...dependencyOnValueValidValues
    ];

    final valuesTitles = valuesWithChooseSpec
        .map(
          (
            SelectableCategorySpecValue value,
          ) =>
              value.value,
        )
        .toList();

    final selectedValue = valuesWithChooseSpec.firstWhere(
      (
        SelectableCategorySpecValue value,
      ) =>
          value == inputtedCategorySpecIdToValue[spec.id],
      orElse: () => valuesWithChooseSpec.first,
    );

    final isDependantOnSpecValid =
        spec.parentDependencyCategorySpecId == null ? true : inputtedCategorySpecIdToValue[spec.parentDependencyCategorySpecId] != null;

    final isSpecAbleToSelect = isDependantOnSpecValid;

    return AppLabelValueWidget(
      label: spec.title ?? context.localization.categorySpec,
      valueWidget: AppCustomDropDownWidget<SelectableCategorySpecValue>(
        isMultipleSelect: spec.isMultiple,
        multipleSelectModeSelectedValues: [
          valuesWithChooseSpec[2],
          valuesWithChooseSpec[1],
        ],
        isEditingMode: isSpecAbleToSelect,
        values: valuesWithChooseSpec,
        value: selectedValue,
        valuesTitles: valuesTitles,
        onChanged: (
          SelectableCategorySpecValue value,
        ) {
          final controller = ref.read(
            publishAdControllerProvider.notifier,
          );
          controller.updateInputtedCategorySpecValue(
            spec: spec,
            value: value,
            isMultiple: spec.isMultiple,
          );
        },
      ),
      isRequired: spec.isRequired,
    );
  }
}