import 'dart:convert';

import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/categories/core/values/enums/category_spec_type_enum.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:dartz/dartz.dart';

import 'core/utils/ad_id_utils.dart';
import 'core/values/enums/ad_type_enum.dart';
import 'core/values/enums/ads_sort_type_enum.dart';

final class AdsServiceHelper {
  const AdsServiceHelper._();

  static String buildDefaultFilters({
    required AdTypeEnum adType,
    required AdsSortTypeEnum sortType,
    double? minPrice,
    double? maxPrice,
  }) {
    final jsonList = <Map<String, dynamic>>[
      {
        'name': 'price',
        'valueConstraints': [
          {
            'name': 'min',
            'value': minPrice?.toString() ?? '',
          },
          {
            'name': 'max',
            'value': maxPrice?.toString() ?? '',
          },
        ],
      },
      {
        'name': 'orderBy',
        'selectedValue': {
          'name': sortType.key,
        },
        'valueList': [
          {
            'name': 'popular',
          },
          {
            'name': 'newest',
          },
          {
            'name': 'oldest',
          },
          {
            'name': 'priceAsc',
          },
          {
            'name': 'priceDesc',
          },
        ],
      },
      {
        'name': 'type',
        'selectedValue': {
          'name': adType.key,
        },
        'valueList': [
          {
            'name': 'on_offer',
          },
          {
            'name': 'wanted',
          },
        ],
      },
    ];

    final encoded = jsonEncode(
      jsonList,
    );

    return """$encoded""";
  }

  static String buildCustomFilters({
    required Category? category,
    required Map<int, SelectableCategorySpecValue> selectableValues,
    required Map<int, Set<SelectableCategorySpecValue>> multipleValues,
    required Map<int, Tuple2<String, String>> quantitativeMinAndMaxValues,
  }) {
    final specs = category?.specs;

    if (specs.isNotNullOrEmpty) {
      final jsonList = [
        for (final spec in specs!)
          switch (spec.type) {
            CategorySpecTypeEnum.selectable => () {
                final selectableSpec = spec as SelectableCategorySpec;
                final selectedValue = selectableValues[selectableSpec.id!];

                return <String, dynamic>{
                  'id': selectableSpec.id,
                  'valueList': [
                    ...selectableSpec.values!.map(
                      (
                        SelectableCategorySpecValue value,
                      ) {
                        return {
                          // 'id': value.id,
                          // 'dependentSpecId': selectableSpec.parentDependencyCategorySpecId,
                          // 'dependentSpecValue': value.parentDependencySelectableCategorySpecValue,
                          'value': value.value,
                        };
                      },
                    )
                  ],
                  'valueConstraints': null,
                  'type': selectableSpec.type.key,
                  'selectedValue': {
                    // 'id': selectedValue?.id ?? null,
                    // 'dependentSpecId': spec.parentDependencyCategorySpecId,
                    // 'dependentSpecValue': selectedValue?.parentDependencySelectableCategorySpecValue,
                    'value': selectedValue?.value ?? '',
                  },
                };
              }(),
            CategorySpecTypeEnum.multiple => () {
                final multipleSpec = spec as SelectableCategorySpec;
                final selectedValues = multipleValues[multipleSpec.id!];

                return <String, dynamic>{
                  'id': multipleSpec.id,
                  'valueList': [
                    ...multipleSpec.values!.map(
                      (
                        SelectableCategorySpecValue value,
                      ) {
                        return {
                          // 'id': value.id,
                          // 'dependentSpecId': multipleSpec.parentDependencyCategorySpecId,
                          // 'dependentSpecValue': value.parentDependencySelectableCategorySpecValue,
                          'value': value.value,
                          'selected': selectedValues?.contains(
                                value,
                              ) ??
                              false,
                        };
                      },
                    )
                  ],
                  'valueConstraints': null,
                  'type': multipleSpec.type.key,
                };
              }(),
            CategorySpecTypeEnum.quantitative => () {
                final quantitativeSpec = spec as QuantitativeCategorySpec;
                final selectedMinAndMax = quantitativeMinAndMaxValues[quantitativeSpec.id!];

                return <String, dynamic>{
                  'id': quantitativeSpec.id,
                  'valueList': null,
                  'valueConstraints': [
                    {
                      'name': 'min',
                      'value':
                          (selectedMinAndMax?.value1).isNullOrEmpty ? '' : selectedMinAndMax?.value1,
                    },
                    {
                      'name': 'max',
                      'value':
                          (selectedMinAndMax?.value2).isNullOrEmpty ? '' : selectedMinAndMax?.value2,
                    },
                  ],
                  'type': quantitativeSpec.type.key,
                };
              }(),
          },
      ];

      final encoded = jsonEncode(
        jsonList,
      );

      return """$encoded""";
    }

    return '[]';
  }

  static List<String> buildCategorySpecs({
    required Category category,
    required Map<int, SelectableCategorySpecValue> selectableValues,
    required Map<int, Set<SelectableCategorySpecValue>> multipleValues,
    required Map<int, String> quantitativeValues,
  }) {
    final specs = category.specs;

    if (specs.isNotNullOrEmpty) {
      final jsonStringsList = [
        for (final spec in specs!)
          jsonEncode(
            switch (spec.type) {
              CategorySpecTypeEnum.selectable => () {
                  final selectableSpec = spec as SelectableCategorySpec;
                  final selectedValue = selectableValues[selectableSpec.id!];

                  final valueList = [
                    ...selectableSpec.values!.map(
                      (
                        SelectableCategorySpecValue value,
                      ) {
                        return {
                          'id': value.id,
                          'dependentSpecId': selectableSpec.parentDependencyCategorySpecId,
                          'dependentSpecValue': value.parentDependencySelectableCategorySpecValue,
                          'value': value.value,
                          'selected': value == selectedValue,
                        };
                      },
                    )
                  ];

                  return <String, dynamic>{
                    'id': selectableSpec.id,
                    'title': selectableSpec.title,
                    'adTypes': [
                      selectableSpec.isAbleToSpecifyWhenAdIsDemand ?? true
                          ? [
                              AdTypeEnum.supply.key,
                              AdTypeEnum.demand.key,
                            ]
                          : [
                              AdTypeEnum.supply.key,
                            ],
                    ],
                    'valueType': selectableSpec.type.key,
                    'valueList': valueList,
                    'activeValueList': valueList,
                    'valueConstraints': null,
                    'measurementUnit': null,
                    'isRequired': selectableSpec.isRequired,
                    'endValueSet': {
                      'id': AdIdUtils.generateRandomAdEndValueSetId(),
                      'value': selectedValue?.value,
                    },
                    'disabled': false,
                  };
                }(),
              CategorySpecTypeEnum.multiple => () {
                  final multipleSpec = spec as SelectableCategorySpec;
                  final selectedValues = multipleValues[multipleSpec.id!];

                  final valueList = [
                    ...multipleSpec.values!.map(
                      (
                        SelectableCategorySpecValue value,
                      ) {
                        return {
                          'id': value.id,
                          'dependentSpecId': multipleSpec.parentDependencyCategorySpecId,
                          'dependentSpecValue': value.parentDependencySelectableCategorySpecValue,
                          'value': value.value,
                          'selected': selectedValues?.contains(
                                value,
                              ) ??
                              false,
                        };
                      },
                    )
                  ];

                  return <String, dynamic>{
                    'id': multipleSpec.id,
                    'title': multipleSpec.title,
                    'adTypes': [
                      multipleSpec.isAbleToSpecifyWhenAdIsDemand ?? true
                          ? [
                              AdTypeEnum.supply.key,
                              AdTypeEnum.demand.key,
                            ]
                          : [
                              AdTypeEnum.supply.key,
                            ],
                    ],
                    'valueType': multipleSpec.type.key,
                    'valueConstraints': null,
                    'valueList': valueList,
                    'activeValueList': valueList,
                    'measurementUnit': null,
                    'isRequired': multipleSpec.isRequired,
                    'endValueSet': {
                      'id': AdIdUtils.generateRandomAdEndValueSetId(),
                      'value': selectableValues.values.isNullOrEmpty
                          ? null
                          : '${selectableValues.values.first.value}${selectableValues.length > 1 ? '+${selectableValues.length - 1}' : ''}'
                    },
                    'disabled': false,
                  };
                }(),
              CategorySpecTypeEnum.quantitative => () {
                  final quantitativeSpec = spec as QuantitativeCategorySpec;
                  final quantitativeValue = quantitativeValues[quantitativeSpec.id!];

                  return <String, dynamic>{
                    'id': quantitativeSpec.id,
                    'title': quantitativeSpec.title,
                    'adTypes': [
                      quantitativeSpec.isAbleToSpecifyWhenAdIsDemand ?? true
                          ? [
                              AdTypeEnum.supply.key,
                              AdTypeEnum.demand.key,
                            ]
                          : [
                              AdTypeEnum.supply.key,
                            ],
                    ],
                    'valueList': null,
                    'activeValueList': null,
                    'valueConstraints': {
                      'min': quantitativeSpec.minValueConstraint,
                      'max': quantitativeSpec.maxValueConstraint,
                    },
                    'measurementUnit': quantitativeSpec.measurementUnit,
                    'type': quantitativeSpec.type.key,
                    'isRequired': quantitativeSpec.isRequired,
                    'endValueSet': {
                      'id': AdIdUtils.generateRandomAdEndValueSetId(),
                      'value': quantitativeValue == null
                          ? null
                          : double.tryParse(
                              quantitativeValue,
                            ),
                    },
                    'disabled': false,
                  };
                }(),
            },
          ),
      ];

      return jsonStringsList;
    }

    return [];
  }
}