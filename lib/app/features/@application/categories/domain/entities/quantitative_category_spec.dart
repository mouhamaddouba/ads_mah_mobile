import 'dart:convert';

import '../../core/values/enums/category_spec_type_enum.dart';
import 'category_spec.dart';

class QuantitativeCategorySpec extends CategorySpec {
  final double? minValueConstraint;
  final double? maxValueConstraint;
  final String? measurementUnit;

  const QuantitativeCategorySpec({
    required super.id,
    super.dependantOnCategorySpecId,
    super.title,
    super.isAbleToSpecifyWhenAdIsDemand = true,
    super.isRequired = false,
    this.minValueConstraint,
    this.maxValueConstraint,
    this.measurementUnit,
  });

  @override
  CategorySpecTypeEnum get type => CategorySpecTypeEnum.quantitative;

  factory QuantitativeCategorySpec.fromJson(
    Map<String, dynamic> json,
  ) {
    final isAbleToSpecifyWhenAdIsDemand = (jsonDecode(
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

    final minValueConstraint = quantativeValueConstraintsMap == null ? null : (quantativeValueConstraintsMap['min'] as int?)?.toDouble();

    final maxValueConstraint = quantativeValueConstraintsMap == null ? null : (quantativeValueConstraintsMap['max'] as int?)?.toDouble();

    return QuantitativeCategorySpec(
      id: json['id'] as int,
      title: json['title'] as String?,
      isAbleToSpecifyWhenAdIsDemand: isAbleToSpecifyWhenAdIsDemand,
      minValueConstraint: minValueConstraint,
      maxValueConstraint: maxValueConstraint,
      measurementUnit: json['measurementUnit'] as String?,
      isRequired: json['isRequired'] as bool,
    );
  }
}