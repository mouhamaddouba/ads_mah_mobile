import 'dart:convert';

import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category_spec_selectable_value.dart';

import '../../core/values/enums/category_spec_type_enum.dart';
import 'category_spec_quantative_value_constraint.dart';

class CategorySpec {
  final int? id;
  final CategorySpec? parentCategorySpec;
  final String? title;
  final bool isAbleToSpecifyWhenAdIsDemand;
  final List<CategorySpecSelectableValue>? selectableValues;
  final CategorySpecQuantativeValueConstraints? quantativeValueConstraints;
  final String? measurementUnit;
  final bool isRequired;

  CategorySpecTypeEnum get type => selectableValues != null ? CategorySpecTypeEnum.selectable : CategorySpecTypeEnum.quantative;

  const CategorySpec({
    this.id,
    this.parentCategorySpec,
    this.title,
    this.isAbleToSpecifyWhenAdIsDemand = true,
    this.selectableValues,
    this.quantativeValueConstraints,
    this.measurementUnit,
    this.isRequired = false,
  });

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
          element.key == json['valueType'] as String,
    );

    int? parentCategorySpecId;

    final selectableValues = type == CategorySpecTypeEnum.quantative
        ? null
        : () {
            final selectableValuesMaps = (jsonDecode(
              json['valueList'],
            ) as List)
                .cast<Map<String, dynamic>>();

            return selectableValuesMaps.map(
              (
                Map<String, dynamic> selectableValueMap,
              ) {
                final selectableValue = CategorySpecSelectableValue.fromJson(
                  selectableValueMap,
                );

                parentCategorySpecId ??= selectableValueMap['dependentSpecId'] as int?;

                return selectableValue;
              },
            ).toList();
          }();

    final quantativeValueConstraintsMap = json['valueConstraints'] == null
        ? null
        : jsonDecode(
            json['valueConstraints'],
          ) as Map<String, dynamic>;

    final quantativeValueConstraints = quantativeValueConstraintsMap == null
        ? null
        : CategorySpecQuantativeValueConstraints(
            min: (quantativeValueConstraintsMap['min'] as int?)?.toDouble(),
            max: (quantativeValueConstraintsMap['max'] as int?)?.toDouble(),
          );

    return CategorySpec(
      id: json['id'] as int,
      title: json['title'] as String?,
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand,
      selectableValues: selectableValues,
      parentCategorySpec: parentCategorySpecId == null
          ? null
          : CategorySpec(
              id: parentCategorySpecId,
            ),
      quantativeValueConstraints: quantativeValueConstraints,
      measurementUnit: json['measurementUnit'] as String?,
      isRequired: json['isRequired'] as bool,
    );
  }
}