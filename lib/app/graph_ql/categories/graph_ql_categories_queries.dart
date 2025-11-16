import '../graph_ql_field.dart';
import 'fields/graph_ql_categories_category_field.dart';
import 'fields/graph_ql_categories_category_spec_field.dart';
import 'fields/graph_ql_categories_descendant_category_field.dart';

class GraphQLCategoriesQueries {
  static String categories({
    bool allFields = false,
    // Fields
    bool? categoryIdField,
    bool? categoryTitleField,
    bool? categoryImageUrlField,
    bool? categoryHierarchyRankField,
    bool? categoryDescendantCategoriesField,
    bool? descendantCategoryIdField,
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
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add(
      '\$parentCategoryId: Int',
    );
    arguments.add(
      'parentCategoryId: \$parentCategoryId',
    );

    variables.add(
      '\$enabled: Boolean!',
    );
    arguments.add(
      'enabled: \$enabled',
    );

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
        GraphQLCategoriesCategoryField.id,
      );
    }
    if ((categoryTitleField == true) || (allFields == true && categoryTitleField != false)) {
      fields.add(
        GraphQLCategoriesCategoryField.title,
      );
    }
    if ((categoryImageUrlField == true) || (allFields == true && categoryImageUrlField != false)) {
      fields.add(
        GraphQLCategoriesCategoryField.imageUrl,
      );
    }
    if ((categoryHierarchyRankField == true) ||
        (allFields == true && categoryHierarchyRankField != false)) {
      fields.add(
        GraphQLCategoriesCategoryField.hierarchyRank,
      );
    }

    if ((descendantCategoryIdField == true) ||
        (allFields == true && descendantCategoryIdField != false)) {
      fields.add(
        GraphQLCategoriesDescendantCategoryField.id,
      );
    }
    if ((descendantCategoryTitleField == true) ||
        (allFields == true && descendantCategoryTitleField != false)) {
      fields.add(
        GraphQLCategoriesDescendantCategoryField.title,
      );
    }
    if ((descendantCategoryImageUrlField == true) ||
        (allFields == true && descendantCategoryImageUrlField != false)) {
      fields.add(
        GraphQLCategoriesDescendantCategoryField.imageUrl,
      );
    }
    if ((descendantCategoryHierarchyRankField == true) ||
        (allFields == true && descendantCategoryHierarchyRankField != false)) {
      fields.add(
        GraphQLCategoriesDescendantCategoryField.hierarchyRank,
      );
    }

    if ((categorySpecIdField == true) || (allFields == true && categorySpecIdField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.id,
      );
    }
    if ((categorySpecTitleField == true) || (allFields == true && categorySpecTitleField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.title,
      );
    }
    if ((categorySpecFeaturedAsChildCategoryField == true) ||
        (allFields == true && categorySpecFeaturedAsChildCategoryField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.featuredAsChildCategory,
      );
    }
    if ((categorySpecAdTypesField == true) || (allFields == true && categorySpecAdTypesField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.adTypes,
      );
    }
    if ((categorySpecValueTypeField == true) ||
        (allFields == true && categorySpecValueTypeField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.valueType,
      );
    }
    if ((categorySpecValueListField == true) ||
        (allFields == true && categorySpecValueListField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.valueList,
      );
    }
    if ((categorySpecValueConstraintsField == true) ||
        (allFields == true && categorySpecValueConstraintsField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.valueConstraints,
      );
    }
    if ((categorySpecMeasurementUnitField == true) ||
        (allFields == true && categorySpecMeasurementUnitField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.measurementUnit,
      );
    }
    if ((categorySpecIsRequiredField == true) ||
        (allFields == true && categorySpecIsRequiredField != false)) {
      fields.add(
        GraphQLCategoriesCategorySpecField.isRequired,
      );
    }

    final selectedFields = GraphQLField.buildSelectionSet(
      fields: fields,
    );

    return '''query categories($variableString) {
  categories($argumentString) {
$selectedFields
  }
}''';
  }
}