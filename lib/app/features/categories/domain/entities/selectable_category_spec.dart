import 'dart:convert';

import '../../core/values/enums/category_spec_type_enum.dart';
import 'category_spec.dart';
import 'selectable_category_spec_value.dart';

class SelectableCategorySpec extends CategorySpec {
  final int? parentDependencyCategorySpecId;
  final bool isMultiple;
  final List<SelectableCategorySpecValue> values;

  @override
  CategorySpecTypeEnum get type =>
      isMultiple ? CategorySpecTypeEnum.multiple : CategorySpecTypeEnum.selectable;

  const SelectableCategorySpec({
    required super.id,
    super.title,
    required super.featuredAsChildCategory,
    super.isAbleToSpecifyWhenAdIsDemand = true,
    super.isRequired = false,
    this.parentDependencyCategorySpecId,
    this.isMultiple = false,
    required this.values,
  });

  List<SelectableCategorySpecValue> dependencyOnValueValidValues({
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValue,
  }) {
    return [
      ...values,
    ]..removeWhere(
        (
          SelectableCategorySpecValue value,
        ) {
          final parentId = parentDependencyCategorySpecId;
          if (parentId == null) {
            return false;
          }

          final dependencyValue = value.parentDependencySelectableCategorySpecValue;
          if (dependencyValue == null) {
            return false;
          }

          final singleParent = selectableCategorySpecIdToValue[parentId];
          final multipleParent = multipleCategorySpecIdToValue[parentId];

          final noParentSelected =
              singleParent == null && (multipleParent == null || multipleParent.isEmpty);
          if (noParentSelected) {
            return true;
          }

          final singleMismatch = singleParent?.value != dependencyValue;
          final multipleMismatch = !(multipleParent?.any(
                (
                  SelectableCategorySpecValue selectedParent,
                ) =>
                    selectedParent.value == dependencyValue,
              ) ??
              false);

          return singleMismatch && multipleMismatch;
        },
      );
  }

  bool isSpecDependencyValid({
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValue,
  }) {
    final noParentSpec = parentDependencyCategorySpecId == null;

    if (noParentSpec) {
      return true;
    }

    final isParentSpecSelectedFromSingle =
        selectableCategorySpecIdToValue[parentDependencyCategorySpecId] != null;
    final isParentSpecSelectedFromMultiple =
        multipleCategorySpecIdToValue[parentDependencyCategorySpecId] != null;

    return isParentSpecSelectedFromSingle || isParentSpecSelectedFromMultiple;
  }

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
      featuredAsChildCategory: json['featuredAsChildCategory'] as bool,
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand,
      values: values,
      parentDependencyCategorySpecId: parentDependencyCategorySpecId,
      isRequired: json['isRequired'] as bool,
      isMultiple: isMultiple,
    );
  }
}