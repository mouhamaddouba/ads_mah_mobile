import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/graph_ql/categories/graph_ql_categories_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'domain/entities/category.dart';

class CategoriesService {
  final Ref ref;

  const CategoriesService({
    required this.ref,
  });

  Future<Either<Failure, List<Category>>> getAll({
    bool allParameters = false,
    bool allFields = false,
    // Parameters
    bool? parentCategoryIdParameter,
    int? parentCategoryIdParameterValue,
    bool? enabledParameter,
    bool? enabledParameterValue,
    bool? idParameter,
    int? idParameterValue,
    // Fields
    bool? categoryIdField,
    bool? categoryTitleField,
    bool? categoryImageUrlField,
    bool? categoryHierarchyRankField,
    bool? categoryDescendantCategoriesField,
    bool? descendantCategoryIdField,
    bool? descendantCategoryParentCategoryIdField,
    bool? descendantCategoryTitleField,
    bool? descendantCategoryImageUrlField,
    bool? descendantCategoryHierarchyRankField,
    bool? descendantCategoryCategorySpecsField,
    bool? categorySpecIdField,
    bool? categorySpecTitleField,
    bool? categorySpecFeaturedAsChildCategoryField,
    bool? categorySpecAdTypesField,
    bool? categorySpecValueTypeField,
    bool? categorySpecValueListField,
    bool? categorySpecValueConstraintsField,
    bool? categorySpecMeasurementUnitField,
    bool? categorySpecIsRequiredField,
  }) async {
    late final Either<Failure, List<Category>> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      customPath: '${AppUrls.serverUrl}/api',
      document: GraphQLCategoriesQueries.categories(
        allParameters: allParameters,
        allFields: allFields,
        parentCategoryIdParameter: parentCategoryIdParameter,
        enabledParameter: enabledParameter,
        idParameter: idParameter,
        categoryIdField: categoryIdField,
        categoryTitleField: categoryTitleField,
        categoryImageUrlField: categoryImageUrlField,
        categoryHierarchyRankField: categoryHierarchyRankField,
        categoryDescendantCategoriesField: categoryDescendantCategoriesField,
        descendantCategoryIdField: descendantCategoryIdField,
        descendantCategoryParentCategoryIdField: descendantCategoryParentCategoryIdField,
        descendantCategoryTitleField: descendantCategoryTitleField,
        descendantCategoryImageUrlField: descendantCategoryImageUrlField,
        descendantCategoryHierarchyRankField: descendantCategoryHierarchyRankField,
        descendantCategoryCategorySpecsField: descendantCategoryCategorySpecsField,
        categorySpecIdField: categorySpecIdField,
        categorySpecTitleField: categorySpecTitleField,
        categorySpecFeaturedAsChildCategoryField: categorySpecFeaturedAsChildCategoryField,
        categorySpecAdTypesField: categorySpecAdTypesField,
        categorySpecValueTypeField: categorySpecValueTypeField,
        categorySpecValueListField: categorySpecValueListField,
        categorySpecValueConstraintsField: categorySpecValueConstraintsField,
        categorySpecMeasurementUnitField: categorySpecMeasurementUnitField,
        categorySpecIsRequiredField: categorySpecIsRequiredField,
      ),
      variables: {
        if (parentCategoryIdParameter == true || allParameters)
          'parentCategoryId': parentCategoryIdParameterValue,
        if (enabledParameter == true || allParameters) 'enabled': enabledParameterValue,
        if (idParameter == true || allParameters) 'id': idParameterValue,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final categoriesResponse = (result['categories'] as List).cast<Map<String, dynamic>>();

        eitherResult = Right(
          categoriesResponse.map(
            (
              Map<String, dynamic> categoryMap,
            ) {
              final category = Category.fromJson(
                categoryMap,
              );
              return category;
            },
          ).toList(),
        );
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }
}