import 'dart:convert';

import '../../core/values/enums/category_spec_type_enum.dart';
import 'category_spec.dart';
import 'selectable_category_spec_value.dart';

class SelectableCategorySpec extends CategorySpec {
  final int? parentDependencyCategorySpecId;
  final bool isMultiple;
  final List<SelectableCategorySpecValue> values;

  const SelectableCategorySpec({
    required super.id,
    super.title,
    super.isAbleToSpecifyWhenAdIsDemand = true,
    super.isRequired = false,
    this.parentDependencyCategorySpecId,
    this.isMultiple = false,
    required this.values,
  });

  @override
  CategorySpecTypeEnum get type => isMultiple ? CategorySpecTypeEnum.multiple : CategorySpecTypeEnum.selectable;

  factory SelectableCategorySpec.fromJson({
    required Map<String, dynamic> json,
    required bool isMultiple,
  }) {
    final isAbleToSpecifyWhenAdIsDemand = (jsonDecode(
          json['adTypes'],
        ) as List)
            .cast<String>()
            .length ==
        2;

    int? parentDependencyCategorySpecId;

    final values = () {
      final valuesMaps = (jsonDecode(
        json['valueList'],
      ) as List)
          .cast<Map<String, dynamic>>();

      return valuesMaps.map(
        (
          Map<String, dynamic> valuesMap,
        ) {
          final selectableValue = SelectableCategorySpecValue.fromJson(
            valuesMap,
          );

          parentDependencyCategorySpecId ??= valuesMap['dependentSpecId'] as int?;

          return selectableValue;
        },
      ).toList();
    }();

    return SelectableCategorySpec(
      id: json['id'] as int,
      title: json['title'] as String?,
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand,
      values: values,
      parentDependencyCategorySpecId: parentDependencyCategorySpecId,
      isRequired: json['isRequired'] as bool,
      isMultiple: isMultiple,
    );
  }
}