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
    final categorySpecIdToValue = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.categorySpecIdToValue,
      ),
    );

    print('build $spec');

    final isDependantOnSpecValid = spec.dependantOnCategorySpecId == null ? true : categorySpecIdToValue[spec.dependantOnCategorySpecId] != null;

    // final isDependantOnValueNotSelected = categorySpecIdToValue[spec.id] == null;

    final isSpecAbleToSelect = isDependantOnSpecValid;

    final valuesWithChooseSpec = <SelectableCategorySpecValue>[
      SelectableCategorySpecValue.chooseSelectableCategorySpecValue(
        title: '${context.localization.choose} ${spec.title}',
      ),
      ...spec.values
    ];

    final valuesTitles = valuesWithChooseSpec
        .map(
          (
            SelectableCategorySpecValue value,
          ) =>
              value.value,
        )
        .toList();

    return AppLabelValueWidget(
      label: spec.title ?? context.localization.categorySpec,
      valueWidget: AppCustomDropDownWidget<SelectableCategorySpecValue>(
        isEditingMode: isSpecAbleToSelect,
        values: valuesWithChooseSpec,
        initialValue: valuesWithChooseSpec.first,
        valuesTitles: valuesTitles,
        onChanged: (
          SelectableCategorySpecValue value,
        ) {
          final controller = ref.read(
            publishAdControllerProvider.notifier,
          );
          controller.updateCategorySpecValue(
            spec: spec,
            value: value.id == -1 ? null : value,
          );

          // final controller = ref.read(
          //   publishAdControllerProvider.notifier,
          // );
          // final ad = ref
          //     .read(
          //       publishAdControllerProvider,
          //     )
          //     .ad;
          // controller.updateAd(
          //   ad: ad.copyWith(
          //     type: value,
          //   ),
          // );
        },
      ),
      isRequired: spec.isRequired,
    );
  }
}