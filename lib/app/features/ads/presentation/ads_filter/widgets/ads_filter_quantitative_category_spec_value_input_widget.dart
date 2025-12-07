import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../hooks/ads_filter_quantitative_category_spec_value_hook.dart';
import '../providers/ads_filter_controller_provider.dart';

class AdsFilterQuantitativeCategorySpecValueInputWidget extends HookConsumerWidget {
  final QuantitativeCategorySpec spec;
  final bool isForMaxValue;

  const AdsFilterQuantitativeCategorySpecValueInputWidget({
    super.key,
    required this.spec,
    this.isForMaxValue = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final quantitativeValue = ref.watch(
      adsFilterControllerProvider.select(
        (value) {
          final quantitativeSpecValue =
              value.data.quantitativeCategorySpecIdToMinAndMaxValues[spec.id] ??
                  const Tuple2(
                    '',
                    '',
                  );

          return isForMaxValue ? quantitativeSpecValue.value2 : quantitativeSpecValue.value1;
        },
      ),
    );

    final isValueValid = ref.read(
      adsFilterControllerProvider.select(
        (value) => value.data.isQuantitativeSpecValueValid(
          value: quantitativeValue,
        ),
      ),
    );

    final isValueWithinRange = ref.read(
      adsFilterControllerProvider.select(
        (value) => value.data.isQuantitativeSpecValueWithinConstraintsRange(
          spec: spec,
          value: quantitativeValue,
          isForMaxValue: isForMaxValue,
        ),
      ),
    );

    final minConstraint = spec.minValueConstraint == null ? '' : ' (${spec.minValueConstraint})';
    final maxConstraint = spec.maxValueConstraint == null ? '' : ' (${spec.maxValueConstraint})';

    final adsFilterQuantitativeCategorySpecValueTextEditingController =
        useAdsFilterQuantitativeCategorySpecValue(
      ref: ref,
      initialText: quantitativeValue,
      spec: spec,
      isForMaxValue: isForMaxValue,
    );

    final isValueEmpty = adsFilterQuantitativeCategorySpecValueTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: isForMaxValue
          ? '${context.localization.maximum}$maxConstraint'
          : '${context.localization.minimum}$minConstraint',
      valueWidget: Row(
        children: [
          // Text field
          Expanded(
            child: AppTextFieldWidget(
              text: quantitativeValue,
              textController: adsFilterQuantitativeCategorySpecValueTextEditingController,
              keyboardType: TextInputType.numberWithOptions(
                decimal: true,
              ),
              textAlign: TextAlign.start,
              hintText: ' ',
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Measurement unit
          AppTextWidget(
            spec.measurementUnit ?? context.localization.measurementUnit,
          ),
        ],
      ),
      description: isValueEmpty
          ? null
          : isValueValid && isValueWithinRange
              ? null
              : context.localization.invalidValue,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}