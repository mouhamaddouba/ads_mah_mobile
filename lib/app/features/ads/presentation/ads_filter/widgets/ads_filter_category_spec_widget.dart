import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/core/values/enums/category_spec_type_enum.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../categories/domain/entities/category_spec.dart';
import '../../../core/values/enums/ads_filter_options_type_enum.dart';
import '../providers/ads_filter_controller_provider.dart';

class AdsFilterCategorySpecWidget extends ConsumerWidget {
  final CategorySpec spec;

  const AdsFilterCategorySpecWidget({
    super.key,
    required this.spec,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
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

    final quantitativeCategorySpecIdToMinAndMaxValues = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.quantitativeCategorySpecIdToMinAndMaxValues,
      ),
    );

    int? multipleOtherValuesCount;

    bool isValid = true;

    final selectedValues = () {
      // Selectable
      if (spec.type == CategorySpecTypeEnum.selectable) {
        return selectableCategorySpecIdToValue[spec.id!]?.value;
      }

      // Multiple
      if (spec.type == CategorySpecTypeEnum.multiple) {
        final values = multipleCategorySpecIdToValues[spec.id!];

        if (values.isNotNullOrEmpty) {
          multipleOtherValuesCount = values.isNullOrEmpty
              ? null
              : values!.length == 1
                  ? null
                  : values!.length;

          return values
              ?.map(
                (
                  SelectableCategorySpecValue value,
                ) =>
                    value.value,
              )
              .join(
                ', ',
              );
        }
      }

      // Quantitative
      if (spec.type == CategorySpecTypeEnum.quantitative) {
        final quantitativeSpec = spec as QuantitativeCategorySpec;

        final minAndMaxValues = quantitativeCategorySpecIdToMinAndMaxValues[spec.id!];

        String? selectedValues;

        final bool hasMin = minAndMaxValues?.value1.isNotNullOrEmpty ?? false;
        final bool hasMax = minAndMaxValues?.value2.isNotNullOrEmpty ?? false;

        final isMinValid = ref.read(
          adsFilterControllerProvider.select(
            (value) => !hasMin
                ? true
                : value.data.isQuantitativeSpecValueWithinConstraintsRange(
                    spec: quantitativeSpec,
                    value: minAndMaxValues!.value1,
                    isForMaxValue: false,
                  ),
          ),
        );

        final isMaxValid = ref.read(
          adsFilterControllerProvider.select(
            (value) => !hasMax
                ? true
                : value.data.isQuantitativeSpecValueWithinConstraintsRange(
                    spec: quantitativeSpec,
                    value: minAndMaxValues!.value2,
                    isForMaxValue: true,
                  ),
          ),
        );

        if (!isMinValid || !isMaxValid) {
          isValid = false;
          return context.localization.invalidValues;
        }

        final measurementUnit = quantitativeSpec.measurementUnit;
        final measurementUnitText = measurementUnit == null ? '' : ' $measurementUnit';

        if (hasMin && !hasMax) {
          selectedValues =
              '${context.localization.minimum} ${minAndMaxValues!.value1}$measurementUnitText';
        } else if (hasMax && !hasMin) {
          selectedValues =
              '${context.localization.maximum} ${minAndMaxValues!.value2}$measurementUnitText';
        } else if (hasMin && hasMax) {
          selectedValues =
              '[${minAndMaxValues!.value1} - ${minAndMaxValues!.value2}]$measurementUnitText';
        }

        return selectedValues;
      }
    }();

    final multipleText =
        spec.type != CategorySpecTypeEnum.multiple ? '' : ' (${context.localization.multiple})';

    final isSpecDependencyValid = spec is! SelectableCategorySpec
        ? true
        : (spec as SelectableCategorySpec).isSpecDependencyValid(
            selectableCategorySpecIdToValue: selectableCategorySpecIdToValue,
            multipleCategorySpecIdToValues: multipleCategorySpecIdToValues,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppTextWidget(
          spec.title ?? context.localization.title,
          fontWeight: FontWeight.w800,
          textColor:
              !isSpecDependencyValid ? context.theme.disabledColor : context.theme.colorScheme.onSurface,
          children: [
            // Multiple text
            if (multipleText.isNotNullOrEmpty)
              AppTextWidget(
                multipleText,
                textColor: AppColors.blue01,
                fontWeight: FontWeight.w800,
              ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        AppContainerWidget(
          padding: EdgeInsetsDirectional.zero,
          borderRadius: AppDimensions.zero,
          child: Row(
            children: [
              Expanded(
                // Multiple other values
                child: AppTextWidget(
                  multipleOtherValuesCount == null ? '' : '($multipleOtherValuesCount) ',
                  textColor: AppColors.blue01,
                  fontWeight: FontWeight.w800,
                  maxLines: 1,
                  children: [
                    // Selected category spec values
                    AppTextWidget(
                      selectedValues ?? context.localization.all,
                      textColor: !isSpecDependencyValid
                          ? context.theme.disabledColor
                          : isValid
                              ? context.theme.colorScheme.onSurface
                              : context.theme.colorScheme.error,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),

              // Arrow
              AppIconWidget(
                iconData: Icons.arrow_forward_ios,
                color: !isSpecDependencyValid
                    ? context.theme.disabledColor
                    : context.theme.colorScheme.onSurface,
              ),
            ],
          ),
          onTap: () {
            if (isSpecDependencyValid) {
              final controller = ref.read(
                adsFilterControllerProvider.notifier,
              );
              controller.updateSelectedCategorySpecFilter(
                spec: spec,
              );
              controller.updateCurrentFilterOptions(
                currentFilterOptions: AdsFilterOptionsTypeEnum.categorySpec,
              );
            }
          },
        ),
      ],
    );
  }
}