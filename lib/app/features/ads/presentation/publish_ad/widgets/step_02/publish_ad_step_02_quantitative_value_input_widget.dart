import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/step_02/publish_ad_quantitative_category_spec_value_hook.dart';
import '../../providers/publish_ad_controller_provider.dart';

class PublishAdStep02QuantitativeCategorySpecInputWidget extends HookConsumerWidget {
  final QuantitativeCategorySpec spec;

  const PublishAdStep02QuantitativeCategorySpecInputWidget({
    super.key,
    required this.spec,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final quantitativeCategorySpecIdToValue = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.quantitativeCategorySpecIdToValue,
      ),
    );

    final isQuantitativeValueValid = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isQuantitativeValueValid(
          spec: spec,
        ),
      ),
    );

    final value = quantitativeCategorySpecIdToValue[spec.id] ?? '';

    final publishAdQuantitativeCategorySpecValueTextEditingController =
        usePublishAdQuantitativeCategorySpecValue(
      ref: ref,
      spec: spec,
      initialText: value,
    );

    final isWithMeasurementUnit = spec.measurementUnit != null;
    final hasMin = spec.minValueConstraint != null;
    final hasMax = spec.maxValueConstraint != null;
    final allowedRangeText = () {
      if (hasMin && !hasMax) {
        return '${context.localization.moreThanOrEquals} ${spec.minValueConstraint} ${spec.measurementUnit ?? ''}';
      } else if (!hasMin && hasMax) {
        return '${context.localization.lessThanOrEquals} ${spec.maxValueConstraint} ${spec.measurementUnit ?? ''}';
      } else if (hasMin && hasMax) {
        return '[${spec.minValueConstraint} - ${spec.maxValueConstraint}] ${spec.measurementUnit ?? ''}';
      } else if (!hasMin && !hasMax) {
        return context.localization.unconstrained;
      }
      return '';
    }();

    final allowedRangeTextWithTitle = '${context.localization.allowedRange}: $allowedRangeText';

    return AppLabelValueWidget(
      label: spec.title ?? context.localization.categorySpec,
      valueWidget: Row(
        children: [
          // Text field
          Expanded(
            child: AppTextFieldWidget(
              text: value,
              textController: publishAdQuantitativeCategorySpecValueTextEditingController,
              // isEnabled: !isSavingUserAccountInformation,
              keyboardType: TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              textAlign: TextAlign.start,
              prefixIconData: Icons.scale,
              hintText: ' ',
            ),
          ),

          // Measurement unit
          if (isWithMeasurementUnit)
            AppTextWidget(
              spec.measurementUnit!,
            ).addMargin(
              start: AppDimensions.marginOrPadding10,
            ),
        ],
      ),
      description: isQuantitativeValueValid
          ? allowedRangeTextWithTitle
          : context.localization.valueIsOutOfAllowedRange,
      descriptionColor: isQuantitativeValueValid ? AppColors.blue01 : context.theme.colorScheme.error,
      isRequired: spec.isRequired,
    );
  }
}