import 'dart:convert';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';

import '../../core/values/enums/category_spec_type_enum.dart';
import 'category_spec.dart';

class QuantitativeCategorySpec extends CategorySpec {
  final int? minValueConstraint;
  final int? maxValueConstraint;
  final String? measurementUnit;

  @override
  CategorySpecTypeEnum get type => CategorySpecTypeEnum.quantitative;

  const QuantitativeCategorySpec({
    super.id,
    super.title,
    super.featuredAsChildCategory,
    super.isAbleToSpecifyWhenAdIsDemand,
    super.isRequired,
    this.minValueConstraint,
    this.maxValueConstraint,
    this.measurementUnit,
  });

  const QuantitativeCategorySpec.defaultObj()
      : this(
          id: -1,
          title: '',
          featuredAsChildCategory: false,
          isAbleToSpecifyWhenAdIsDemand: true,
          isRequired: false,
          minValueConstraint: null,
          maxValueConstraint: null,
          measurementUnit: '',
        );

  factory QuantitativeCategorySpec.fromJson(
    Map<String, dynamic> json,
  ) {
    final isAbleToSpecifyWhenAdIsDemand = json['adTypes'] == null
        ? null
        : (jsonDecode(
              json['adTypes'],
            ) as List)
                .cast<String>()
                .length ==
            2;

    final quantativeValueConstraintsMap = json['valueConstraints'] == null
        ? null
        : jsonDecode(
            json['valueConstraints'],
          ) as Map<String, dynamic>;

    final minValueConstraint = quantativeValueConstraintsMap == null
        ? null
        : AppJsonUtils.asInt(quantativeValueConstraintsMap['min']);

    final maxValueConstraint = quantativeValueConstraintsMap == null
        ? null
        : AppJsonUtils.asInt(quantativeValueConstraintsMap['max']);

    return QuantitativeCategorySpec(
      id: AppJsonUtils.asInt(json['id']),
      title: AppJsonUtils.asString(json['title']),
      featuredAsChildCategory: AppJsonUtils.asBool(json['featuredAsChildCategory']),
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand,
      minValueConstraint: minValueConstraint,
      maxValueConstraint: maxValueConstraint,
      measurementUnit: json['measurementUnit'] as String?,
      isRequired: AppJsonUtils.asBool(json['isRequired']),
    );
  }

  QuantitativeCategorySpec copyWith({
    int? id,
    String? title,
    bool? featuredAsChildCategory,
    bool? isAbleToSpecifyWhenAdIsDemand,
    bool? isRequired,
    int? minValueConstraint,
    int? maxValueConstraint,
    String? measurementUnit,
  }) {
    return QuantitativeCategorySpec(
      id: id ?? this.id,
      title: title ?? this.title,
      featuredAsChildCategory: featuredAsChildCategory ?? this.featuredAsChildCategory,
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand ?? this.isAbleToSpecifyWhenAdIsDemand,
      isRequired: isRequired ?? this.isRequired,
      minValueConstraint: minValueConstraint ?? this.minValueConstraint,
      maxValueConstraint: maxValueConstraint ?? this.maxValueConstraint,
      measurementUnit: measurementUnit ?? this.measurementUnit,
    );
  }
}