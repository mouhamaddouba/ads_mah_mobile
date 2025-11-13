import '../graph_ql_field.dart';
import 'fields/graph_ql_categories_category.dart';
import 'fields/graph_ql_categories_category_spec.dart';
import 'fields/graph_ql_categories_descendant_category.dart';

class GraphQLCategoriesQueries {
  static String categories({
    bool allParameters = false,
    bool allFields = false,
    // Parameters
    bool? parentCategoryIdParameter,
    // Fields
    bool? categoryIdField,
    bool? categoryTitleField,
    bool? categoryHierarchyRankField,
    bool? categoryDescendantCategoriesField,
    bool? descendantCategoryIdField,
    bool? descendantCategoryTitleField,
    bool? descendantCategoryHierarchyRankField,
    bool? descendantCategoryCategorySpecsField,
    bool? categorySpecIdField,
    bool? categorySpecTitleField,
    bool? categorySpecAdTypesField,
    bool? categorySpecValueTypeField,
    bool? categorySpecValueListField,
    bool? categorySpecValueConstraintsField,
    bool? categorySpecMeasurementUnitField,
    bool? categorySpecIsRequiredField,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    if ((parentCategoryIdParameter == true) ||
        (allParameters == true && parentCategoryIdParameter != false)) {
      variables.add('\$parentCategoryId: Int');
      arguments.add('parentCategoryId: \$parentCategoryId');
    }

    final variableString = variables.join(
      ', ',
    );
    final argumentString = arguments.join(
      ', ',
    );

    // Fields
    final fields = <GraphQLField>[];

    if ((categoryIdField == true) || (allFields == true && categoryIdField != false)) {
      fields.add(
        GraphQLCategoriesCategory.id,
      );
    }
    if ((categoryTitleField == true) || (allFields == true && categoryTitleField != false)) {
      fields.add(
        GraphQLCategoriesCategory.title,
      );
    }
    if ((categoryHierarchyRankField == true) ||
        (allFields == true && categoryHierarchyRankField != false)) {
      fields.add(
        GraphQLCategoriesCategory.hierarchyRank,
      );
    }

    if ((descendantCategoryIdField == true) ||
        (allFields == true && descendantCategoryIdField != false)) {
      fields.add(
        GraphQLCategoriesDescendantCategory.id,
      );
    }
    if ((descendantCategoryTitleField == true) ||
        (allFields == true && descendantCategoryTitleField != false)) {
      fields.add(
        GraphQLCategoriesDescendantCategory.title,
      );
    }
    if ((descendantCategoryHierarchyRankField == true) ||
        (allFields == true && descendantCategoryHierarchyRankField != false)) {
      fields.add(
        GraphQLCategoriesDescendantCategory.hierarchyRank,
      );
    }

    if ((categorySpecIdField == true) || (allFields == true && categorySpecIdField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpec.id,
      );
    }
    if ((categorySpecTitleField == true) || (allFields == true && categorySpecTitleField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpec.title,
      );
    }
    if ((categorySpecAdTypesField == true) || (allFields == true && categorySpecAdTypesField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpec.adTypes,
      );
    }
    if ((categorySpecValueTypeField == true) ||
        (allFields == true && categorySpecValueTypeField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpec.valueType,
      );
    }
    if ((categorySpecValueListField == true) ||
        (allFields == true && categorySpecValueListField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpec.valueList,
      );
    }
    if ((categorySpecValueConstraintsField == true) ||
        (allFields == true && categorySpecValueConstraintsField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpec.valueConstraints,
      );
    }
    if ((categorySpecMeasurementUnitField == true) ||
        (allFields == true && categorySpecMeasurementUnitField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpec.measurementUnit,
      );
    }
    if ((categorySpecIsRequiredField == true) ||
        (allFields == true && categorySpecIsRequiredField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpec.isRequired,
      );
    }

    final selectedFields = GraphQLField.buildSelectionSet(
      fields: fields,
    );

    return '''
      query categories($variableString) {
        categories($argumentString) {
          $selectedFields
        }
      }
    ''';
  }
}