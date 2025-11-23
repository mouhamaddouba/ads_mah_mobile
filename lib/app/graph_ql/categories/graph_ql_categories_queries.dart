import '../graph_ql_field.dart';
import 'fields/graph_ql_category_descendant_category_category_spec_field.dart';
import 'fields/graph_ql_category_descendant_category_field.dart';
import 'fields/graph_ql_category_field.dart';

class GraphQLCategoriesQueries {
  static String categories({
    bool allFields = false,
    bool allParameters = false,
    // Parameters
    bool? parentCategoryIdParameter,
    bool? enabledParameter,
    bool? idParameter,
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
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    if ((parentCategoryIdParameter == true) ||
        (allParameters == true && parentCategoryIdParameter != false)) {
      variables.add('\$parentCategoryId: Int');
      arguments.add('parentCategoryId: \$parentCategoryId');
    }
    if ((enabledParameter == true) || (allParameters == true && enabledParameter != false)) {
      variables.add('\$enabled: Boolean!');
      arguments.add('enabled: \$enabled');
    }
    if ((idParameter == true) || (allParameters == true && idParameter != false)) {
      variables.add('\$id: Int!');
      arguments.add('id: \$id');
    }

    final variableString = variables.join(', ');
    final argumentString = arguments.join(', ');

    // Fields
    final fields = <GraphQLField>[];

    if ((categoryIdField == true) || (allFields == true && categoryIdField != false)) {
      fields.add(GraphQLCategoryField.id);
    }
    if ((categoryTitleField == true) || (allFields == true && categoryTitleField != false)) {
      fields.add(GraphQLCategoryField.title);
    }
    if ((categoryImageUrlField == true) || (allFields == true && categoryImageUrlField != false)) {
      fields.add(GraphQLCategoryField.imageUrl);
    }
    if ((categoryHierarchyRankField == true) ||
        (allFields == true && categoryHierarchyRankField != false)) {
      fields.add(GraphQLCategoryField.hierarchyRank);
    }

    if ((descendantCategoryIdField == true) ||
        (allFields == true && descendantCategoryIdField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryField.id);
    }
    if ((descendantCategoryParentCategoryIdField == true) ||
        (allFields == true && descendantCategoryParentCategoryIdField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryField.parentCategoryId);
    }
    if ((descendantCategoryTitleField == true) ||
        (allFields == true && descendantCategoryTitleField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryField.title);
    }
    if ((descendantCategoryImageUrlField == true) ||
        (allFields == true && descendantCategoryImageUrlField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryField.imageUrl);
    }
    if ((descendantCategoryHierarchyRankField == true) ||
        (allFields == true && descendantCategoryHierarchyRankField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryField.hierarchyRank);
    }

    if ((categorySpecIdField == true) || (allFields == true && categorySpecIdField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.id);
    }
    if ((categorySpecTitleField == true) || (allFields == true && categorySpecTitleField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.title);
    }
    if ((categorySpecFeaturedAsChildCategoryField == true) ||
        (allFields == true && categorySpecFeaturedAsChildCategoryField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.featuredAsChildCategory);
    }
    if ((categorySpecAdTypesField == true) || (allFields == true && categorySpecAdTypesField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.adTypes);
    }
    if ((categorySpecValueTypeField == true) ||
        (allFields == true && categorySpecValueTypeField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.valueType);
    }
    if ((categorySpecValueListField == true) ||
        (allFields == true && categorySpecValueListField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.valueList);
    }
    if ((categorySpecValueConstraintsField == true) ||
        (allFields == true && categorySpecValueConstraintsField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.valueConstraints);
    }
    if ((categorySpecMeasurementUnitField == true) ||
        (allFields == true && categorySpecMeasurementUnitField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.measurementUnit);
    }
    if ((categorySpecIsRequiredField == true) ||
        (allFields == true && categorySpecIsRequiredField != false)) {
      fields.add(GraphQLCategoryDescendantCategoryCategorySpecField.isRequired);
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

  static String category({
    bool allFields = false,
    // Fields
    bool? categoryTitleField,
  }) {
    // Parameters
    final variables = <String>[];
    final arguments = <String>[];

    variables.add(
      '\$id: Int!',
    );
    arguments.add(
      'id: \$id',
    );

    final variableString = variables.join(
      ', ',
    );
    final argumentString = arguments.join(
      ', ',
    );

    // Fields
    final fields = <GraphQLField>[];

    if ((categoryTitleField == true) || (allFields == true && categoryTitleField != false)) {
      fields.add(
        GraphQLCategoryField.title,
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