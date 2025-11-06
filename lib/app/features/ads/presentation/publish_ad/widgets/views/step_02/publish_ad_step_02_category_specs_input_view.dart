import 'package:ads_mah_mobile/app/features/@application/categories/core/values/enums/category_spec_type_enum.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/publish_ad_controller_provider.dart';
import '../../step_02/publish_ad_step_02_selectable_value_input_widget.dart';

class PublishAdStep02CategorySpecsInputView extends ConsumerWidget {
  const PublishAdStep02CategorySpecsInputView({
    super.key,
  });

  Widget _buildDropDown({
    required List<Category> categories,
    required WidgetRef ref,
    required List<Widget> dropDowns,
    required String title,
  }) {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final categoriesWithChooseCategory = [
      Category(
        id: -1,
        hierarchyRank: categories.first.hierarchyRank,
        title: localizations.chooseCategory,
      ),
      ...categories
    ];

    final categoriesLocalizations = categoriesWithChooseCategory
        .map(
          (
            Category category,
          ) =>
              category.title ?? '',
        )
        .toList();

    return AppLabelValueWidget(
      label: title,
      valueWidget: AppCustomDropDownWidget<Category>(
        // isEditingMode: !isSavingUserAccountInformation,
        values: categoriesWithChooseCategory,
        initialValue: categoriesWithChooseCategory.first,
        valuesTitles: categoriesLocalizations,
        onChanged: (
          Category value,
        ) {
          // _updateDropDowns(
          //   category: value,
          //   ref: ref,
          //   dropDowns: dropDowns,
          // );

          final controller = ref.read(
            publishAdControllerProvider.notifier,
          );
          controller.updateSelectedCategory(
            category: value,
          );
        },
      ),
      isRequired: true,
    );
  }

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

    return Column(
      children: leafCategory!.specs!.map(
        (
          CategorySpec spec,
        ) {
          return switch (spec.type) {
            CategorySpecTypeEnum.selectable => PublishAdStep02SelectableCategorySpecInputWidget(
                spec: spec as SelectableCategorySpec,
              ),
            CategorySpecTypeEnum.multiple => Gap(3),
            CategorySpecTypeEnum.quantitative => Gap(3),
          };
        },
      ).toList(),
    );
  }
}