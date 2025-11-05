import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/publish_ad_controller_provider.dart';

class PublishAdStep01CategoryInputView extends HookConsumerWidget {
  const PublishAdStep01CategoryInputView({
    super.key,
  });

  AppCustomDropDownWidget<Category> _buildDropDown({
    required List<Category> categories,
    required WidgetRef ref,
    required List<AppCustomDropDownWidget<Category>> dropDowns,
  }) {
    print('build drop down');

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

    return AppCustomDropDownWidget<Category>(
      // isEditingMode: !isSavingUserAccountInformation,
      values: categoriesWithChooseCategory,
      initialValue: categoriesWithChooseCategory.first,
      valuesLocalizations: categoriesLocalizations,
      onChanged: (
        Category value,
      ) {
        print('onChanged');

        // if (value.id == -1) {
        //   return;
        // }

        // final controller = ref.read(
        //   publishAdControllerProvider.notifier,
        // );
        // final ad = ref
        //     .read(
        //       publishAdControllerProvider,
        //     )
        //     .ad;
        //
        // controller.updateAd(
        //   ad: ad.copyWith(
        //     category: value,
        //   ),
        // );

        _updateDropDowns(
          category: value,
          ref: ref,
          dropDowns: dropDowns,
        );

        final controller = ref.read(
          publishAdControllerProvider.notifier,
        );
        controller.updateSelectedCategoryLevelToCategory(
          level: value.hierarchyRank,
          category: value,
        );
      },
    );
  }

  void _updateDropDowns({
    required Category category,
    required WidgetRef ref,
    required List<AppCustomDropDownWidget<Category>> dropDowns,
  }) {
    print('update drop downs');

    dropDowns.removeRange(
      category.hierarchyRank,
      dropDowns.length,
    );

    if (category.children != null && category.children!.isNotEmpty) {
      final dropDown = _buildDropDown(
        categories: category.children!,
        ref: ref,
        dropDowns: dropDowns,
      );
      dropDowns.add(
        dropDown,
      );
    }
    //
    // setState(
    //   () {},
    // );
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final dropDowns = useRef<List<AppCustomDropDownWidget<Category>>>(
      [],
    );

    final selectedCategoryLevelToCategory = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.selectedCategoryLevelToCategory,
      ),
    );

    print('build');

    useEffect(
      () {
        final categories = ref.read(
          publishAdControllerProvider.select(
            (value) => value.categories,
          ),
        );

        // Delay?
        if (categories.isEmpty) {
          return;
        }

        dropDowns.value.add(
          _buildDropDown(
            categories: categories,
            ref: ref,
            dropDowns: dropDowns.value,
          ),
        );

        // updating provider early
        // final controller = ref.read(
        //   publishAdControllerProvider.notifier,
        // );
        // controller.updateSelectedCategoryLevelToCategory(
        //   level: categories.first.hierarchyRank,
        //   category: categories.first,
        // );

        return;
      },
      [],
    );

    return AppLabelValueWidget(
      label: context.localization.category,
      valueWidget: Column(
        children: dropDowns.value.map(
          (
            AppCustomDropDownWidget<Category> dropDown,
          ) {
            return dropDown.addMargin(
              bottom: AppDimensions.marginOrPadding10,
            );
          },
        ).toList(),
      ),
      isRequired: true,
    );
  }
}