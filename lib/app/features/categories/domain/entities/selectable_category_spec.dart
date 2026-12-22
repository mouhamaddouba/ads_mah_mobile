import 'dart:convert';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';

import '../../core/values/enums/category_spec_type_enum.dart';
import 'category_spec.dart';
import 'selectable_category_spec_value.dart';

class SelectableCategorySpec extends CategorySpec {
  final bool isMultiple;
  final int? parentDependencyCategorySpecId;
  final List<SelectableCategorySpecValue>? values;

  @override
  CategorySpecTypeEnum get type =>
      isMultiple ? CategorySpecTypeEnum.multiple : CategorySpecTypeEnum.selectable;

  const SelectableCategorySpec({
    super.id,
    super.title,
    super.featuredAsChildCategory,
    super.isAbleToSpecifyWhenAdIsDemand,
    super.isRequired,
    required this.isMultiple,
    this.parentDependencyCategorySpecId,
    this.values,
  });

  const SelectableCategorySpec.defaultObj()
      : this(
          id: -1,
          title: '',
          featuredAsChildCategory: false,
          isAbleToSpecifyWhenAdIsDemand: true,
          isRequired: false,
          isMultiple: false,
          parentDependencyCategorySpecId: -1,
          values: const [],
        );

  List<SelectableCategorySpecValue> dependencyOnValueValidValues({
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues,
  }) {
    return [
      ...values!,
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
          final multipleParent = multipleCategorySpecIdToValues[parentId];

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
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues,
  }) {
    final noParentSpec = parentDependencyCategorySpecId == null;

    if (noParentSpec) {
      return true;
    }

    final isParentSpecSelectedFromSingle =
        selectableCategorySpecIdToValue[parentDependencyCategorySpecId] != null;
    final isParentSpecSelectedFromMultiple =
        multipleCategorySpecIdToValues[parentDependencyCategorySpecId] != null;

    return isParentSpecSelectedFromSingle || isParentSpecSelectedFromMultiple;
  }

  factory SelectableCategorySpec.fromJson({
    required Map<String, dynamic> json,
    required bool isMultiple,
  }) {
    final isAbleToSpecifyWhenAdIsDemand = json['adTypes'] == null
        ? null
        : (jsonDecode(
              json['adTypes'],
            ) as List)
                .cast<String>()
                .length ==
            2;

    int? parentDependencyCategorySpecId;

    final values = () {
      if (json['valueList'] == null) {
        return null;
      }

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

          parentDependencyCategorySpecId ??= AppJsonUtils.asInt(valuesMap['dependentSpecId']);

          return selectableValue;
        },
      ).toList();
    }();

    return SelectableCategorySpec(
      id: AppJsonUtils.asInt(json['id']),
      title: AppJsonUtils.asString(json['title']),
      featuredAsChildCategory: AppJsonUtils.asBool(json['featuredAsChildCategory']),
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand,
      values: values,
      isMultiple: isMultiple,
      parentDependencyCategorySpecId: parentDependencyCategorySpecId,
      isRequired: AppJsonUtils.asBool(json['isRequired']),
    );
  }

  SelectableCategorySpec copyWith({
    int? id,
    String? title,
    bool? featuredAsChildCategory,
    bool? isAbleToSpecifyWhenAdIsDemand,
    bool? isRequired,
    int? parentDependencyCategorySpecId,
    bool? isMultiple,
    List<SelectableCategorySpecValue>? values,
  }) {
    return SelectableCategorySpec(
      id: id ?? this.id,
      title: title ?? this.title,
      featuredAsChildCategory: featuredAsChildCategory ?? this.featuredAsChildCategory,
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand ?? this.isAbleToSpecifyWhenAdIsDemand,
      isRequired: isRequired ?? this.isRequired,
      parentDependencyCategorySpecId:
          parentDependencyCategorySpecId ?? this.parentDependencyCategorySpecId,
      isMultiple: isMultiple ?? this.isMultiple,
      values: values ?? this.values,
    );
  }
}