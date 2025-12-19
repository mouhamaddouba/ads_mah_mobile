import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_print_utils.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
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
    AppPrintUtils.appPrint(
      'SELECTABLE BUILD $spec',
    );

    // We have to use watch here because of categories dependencies (Widgets affect each other)
    final selectableCategorySpecIdToValue = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.selectableCategorySpecIdToValue,
      ),
    );
    final multipleCategorySpecIdToValues = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.multipleCategorySpecIdToValues,
      ),
    );

    // Single selection mode
    final selectedValue = selectableCategorySpecIdToValue[spec.id];

    // Multiple selection mode
    final selectedValues = multipleCategorySpecIdToValues[spec.id];

    final valuesWithChooseSpec = <SelectableCategorySpecValue>[
      SelectableCategorySpecValue.chooseSelectableCategorySpecValueObj(
        title:
            '${context.localization.choose} ${spec.title}${spec.isMultiple ? ' (${context.localization.multiple})' : ''}',
      ),
      ...spec.dependencyOnValueValidValues(
        selectableCategorySpecIdToValue: selectableCategorySpecIdToValue,
        multipleCategorySpecIdToValues: multipleCategorySpecIdToValues,
      ),
    ];

    final valuesTitles = valuesWithChooseSpec
        .map(
          (
            SelectableCategorySpecValue value,
          ) =>
              value.value!,
        )
        .toList();

    // Single selection mode
    final selectedValueFromExtendedChooseSpecList = valuesWithChooseSpec.firstWhere(
      (
        SelectableCategorySpecValue value,
      ) =>
          value.id == selectedValue?.id,
      orElse: () => valuesWithChooseSpec.first,
    );

    // Multiple selection mode
    final selectedValuesFromExtendedChooseSpecList = valuesWithChooseSpec
        .where(
          (
            SelectableCategorySpecValue value,
          ) =>
              selectedValues?.any(
                (
                  SelectableCategorySpecValue selectedValue,
                ) =>
                    selectedValue.id == value.id,
              ) ??
              false,
        )
        .toList();

    final isSpecDependencyValid = spec.isSpecDependencyValid(
      selectableCategorySpecIdToValue: selectableCategorySpecIdToValue,
      multipleCategorySpecIdToValues: multipleCategorySpecIdToValues,
    );

    final isSpecAbleToSelect = isSpecDependencyValid;

    return AppLabelValueWidget(
      label: spec.title ?? context.localization.categorySpec,
      valueWidget: AppCustomDropDownWidget<SelectableCategorySpecValue>(
        isFirstItemChoose: true,
        isMultipleSelect: spec.isMultiple,
        multipleSelectModeSelectedValues: selectedValuesFromExtendedChooseSpecList,
        isEditingMode: isSpecAbleToSelect,
        values: valuesWithChooseSpec,
        value: selectedValueFromExtendedChooseSpecList,
        valuesTitles: valuesTitles,
        onChanged: (
          SelectableCategorySpecValue value,
        ) {
          final controller = ref.read(
            publishAdControllerProvider.notifier,
          );
          if (!spec.isMultiple) {
            controller.updateSelectableCategorySpecValue(
              specId: spec.id!,
              value: value,
            );
          }
          if (spec.isMultiple) {
            controller.updateMultipleCategorySpecValue(
              specId: spec.id!,
              value: value,
            );
          }
        },
        onClear: !spec.isMultiple
            ? null
            : () {
                final controller = ref.read(
                  publishAdControllerProvider.notifier,
                );
                controller.updateMultipleCategorySpecValue(
                  specId: spec.id!,
                  value: SelectableCategorySpecValue.chooseSelectableCategorySpecValueObj(
                    title: '',
                  ),
                  reset: true,
                );
              },
      ),
      isRequired: spec.isRequired!,
    );
  }
}