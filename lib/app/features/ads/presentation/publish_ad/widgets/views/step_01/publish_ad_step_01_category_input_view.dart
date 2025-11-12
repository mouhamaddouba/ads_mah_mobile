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

  Widget _buildDropDown({
    required List<Category> categories,
    Category? selectedCategory,
    required WidgetRef ref,
    required List<Widget> dropDowns,
    required String title,
  }) {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final categoriesWithChooseCategory = [
      Category.chooseCategoryObj(
        hierarchyRank: categories.first.hierarchyRank,
        title: localizations.chooseCategory,
      ),
      ...categories
    ];

    final categoriesTitles = categoriesWithChooseCategory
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
        isFirstItemChoose: true,
        // isEditingMode: !isSavingUserAccountInformation,
        values: categoriesWithChooseCategory,
        value: selectedCategory ?? categoriesWithChooseCategory.first,
        valuesTitles: categoriesTitles,
        onChanged: (
          Category value,
        ) {
          _updateDropDowns(
            category: value,
            ref: ref,
            dropDowns: dropDowns,
          );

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

  void _updateDropDowns({
    required Category category,
    required WidgetRef ref,
    required List<Widget> dropDowns,
  }) {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    dropDowns.removeRange(
      category.hierarchyRank,
      dropDowns.length,
    );

    final categoryIsChooseCategory = category.id == Category.chooseCategoryObjId;
    final categoryHasChildren = category.children != null && category.children!.isNotEmpty;

    if (!categoryIsChooseCategory && categoryHasChildren) {
      final dropDown = _buildDropDown(
        categories: category.children!,
        ref: ref,
        dropDowns: dropDowns,
        title: category.title ?? localizations.category,
      );
      dropDowns.add(
        dropDown,
      );
    }
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final dropDowns = useRef<List<Widget>>(
      [],
    );

    final selectedCategoryLevelToCategory = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.selectedCategoryLevelToCategory,
      ),
    );

    useEffect(
      () {
        final categories = ref.read(
          publishAdControllerProvider.select(
            (value) => value.categories,
          ),
        );

        // Delay? Early return?
        if (categories.isEmpty) {
          return;
        }

        final localizations = ref.read(
          appLocalizationsProvider,
        );

        dropDowns.value.clear();

        final selectedCategoryLevelToCategory = ref.read(
          publishAdControllerProvider.select(
            (value) => value.selectedCategoryLevelToCategory,
          ),
        );

        if (selectedCategoryLevelToCategory.isEmpty) {
          dropDowns.value.add(
            _buildDropDown(
              categories: categories,
              ref: ref,
              dropDowns: dropDowns.value,
              title: localizations.category,
            ),
          );
        }
        if (selectedCategoryLevelToCategory.isNotEmpty) {
          selectedCategoryLevelToCategory.forEach(
            (
              int hierarchyRank,
              Category selectedCategory,
            ) {
              List<Category> siblingCategories = [];

              if (selectedCategory.hierarchyRank == 1) {
                siblingCategories = categories;
              }
              if (selectedCategory.hierarchyRank != 1) {
                // TODO: Needs fixing later
                // final categoryIdToSiblingsIds = ref.read(
                //   publishAdControllerProvider.select(
                //     (value) => value.categoryIdToSiblingsIds,
                //   ),
                // );
                //
                // final categoryIdToCategory = ref.read(
                //   publishAdControllerProvider.select(
                //     (value) => value.categoryIdToCategory,
                //   ),
                // );
                //
                // print('ID TO CATEGORY $categoryIdToCategory');
                //
                // final siblingCategoriesIds = categoryIdToSiblingsIds[selectedCategory.id] ?? [];
                //
                // print('SIBLINGS $categoryIdToCategory');
                //
                // siblingCategories = siblingCategoriesIds
                //     .map(
                //       (
                //         int id,
                //       ) =>
                //           categoryIdToCategory[id]!,
                //     )
                //     .toList();

                for (final category in categories) {
                  if (category.children != null &&
                      category.children!.contains(
                        selectedCategory,
                      )) {
                    siblingCategories = category.children!;
                    break;
                  }
                }
              }

              dropDowns.value.add(
                _buildDropDown(
                  categories: siblingCategories,
                  selectedCategory: selectedCategory,
                  ref: ref,
                  dropDowns: dropDowns.value,
                  title: localizations.category,
                ),
              );
            },
          );
        }

        return;
      },
      [],
    );

    return Column(
      children: dropDowns.value
          .asMap()
          .entries
          .map(
            (
              MapEntry<int, Widget> entry,
            ) =>
                entry.value.addMargin(
              top: entry.key == 0 ? AppDimensions.zero : AppDimensions.marginOrPadding10,
            ),
          )
          .toList(),
    );
  }
}