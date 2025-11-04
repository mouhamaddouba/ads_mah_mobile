import 'dart:convert';

import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category_spec_selectable_value.dart';

import '../../core/values/enums/category_spec_type_enum.dart';

class CategorySpec {
  final int? id;
  final CategorySpec? parentCategorySpec; // not fetched yet
  final String? title;
  final bool isAbleToSpecifyWhenAdIsDemand;
  final CategorySpecTypeEnum? type;
  final List<CategorySpecSelectableValue>? selectableValues;
  final dynamic valuesConstraints;
  final String? measurementUnit;
  final bool isRequired;

  const CategorySpec({
    this.id,
    this.parentCategorySpec,
    this.title,
    this.isAbleToSpecifyWhenAdIsDemand = true,
    this.type,
    this.selectableValues,
    this.valuesConstraints,
    this.measurementUnit,
    this.isRequired = false,
  }) : assert(
          !(type == CategorySpecTypeEnum.selectable && (selectableValues == null || selectableValues.length == 0)),
          'Must have a list of selectable values for a selectable type  category spec',
        );

  factory CategorySpec.fromJson(
    Map<String, dynamic> json,
  ) {
    final isAbleToSpecifyWhenAdIsDemand = (jsonDecode(
          json['adTypes'],
        ) as List)
            .cast<String>()
            .length ==
        2;

    final type = CategorySpecTypeEnum.values.firstWhere(
      (
        element,
      ) =>
          element.key ==
          jsonDecode(
            json['adTypes'],
          ) as String,
    );

    int? parentCategorySpecId;

    final selectableValues = type == CategorySpecTypeEnum.quantative
        ? null
        : () {
            final selectableValuesMap = (jsonDecode(
              json['valueList'],
            ) as List)
                .cast<Map<String, dynamic>>();

            return selectableValuesMap.map(
              (
                Map<String, dynamic> selectableValue,
              ) {
                final categorySpecSelectableValue = CategorySpecSelectableValue.fromJson(
                  selectableValue,
                );

                parentCategorySpecId ??= selectableValue['dependentSpecId'] as int;

                return categorySpecSelectableValue;
              },
            ).toList();
          }();

    return CategorySpec(
      id: json['id'] as int,
      title: json['title'],
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand,
      type: type,
      selectableValues: selectableValues,
      parentCategorySpec: CategorySpec(
        id: parentCategorySpecId,
      ),
      valuesConstraints: json['valueConstraints'],
      measurementUnit: json['measurementUnit'] as String,
      isRequired: json['isRequired'] as bool,
    );
  }
}