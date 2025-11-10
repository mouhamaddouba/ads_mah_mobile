import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/core/values/enums/category_spec_type_enum.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/selectable_category_spec.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../@application/categories/domain/entities/quantitative_category_spec.dart';
import '../../../providers/publish_ad_controller_provider.dart';
import '../../step_02/publish_ad_step_02_quantitative_value_input_widget.dart';
import '../../step_02/publish_ad_step_02_selectable_value_input_widget.dart';

class PublishAdStep02CategorySpecsInputView extends HookConsumerWidget {
  const PublishAdStep02CategorySpecsInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final leafCategory = ref.read(
      publishAdControllerProvider.select(
        (value) => value.leafCategory,
      ),
    );

    useEffect(
      () {
        AppFunctionUtils.delay(
          callback: () {
            final controller = ref.read(
              publishAdControllerProvider.notifier,
            );
            controller.mapLeafCategorySpecToChildrenDependency();
          },
        );
        return;
      },
      [],
    );

    return Column(
      spacing: AppDimensions.marginOrPadding10,
      children: leafCategory!.specs!.map(
        (
          CategorySpec spec,
        ) {
          return switch (spec.type) {
            CategorySpecTypeEnum.selectable => PublishAdStep02SelectableCategorySpecInputWidget(
                spec: spec as SelectableCategorySpec,
              ),
            CategorySpecTypeEnum.multiple => PublishAdStep02SelectableCategorySpecInputWidget(
                spec: spec as SelectableCategorySpec,
              ),
            CategorySpecTypeEnum.quantitative => PublishAdStep02QuantitativeCategorySpecInputWidget(
                spec: spec as QuantitativeCategorySpec,
              ),
          };
        },
      ).toList(),
    );
  }
}