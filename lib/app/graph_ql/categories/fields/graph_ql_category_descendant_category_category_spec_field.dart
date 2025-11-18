import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoryDescendantCategoryCategorySpecField extends GraphQLField {
  const GraphQLCategoryDescendantCategoryCategorySpecField({
    required super.name,
    super.path = const [
      'descendantCategories',
      'categorySpecs',
    ],
  });

  static const id = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'id',
  );
  static const title = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'title',
  );
  static const featuredAsChildCategory = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'featuredAsChildCategory',
  );
  static const adTypes = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'adTypes',
  );
  static const valueType = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'valueType',
  );
  static const valueList = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'valueList',
  );
  static const valueConstraints = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'valueConstraints',
  );
  static const measurementUnit = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'measurementUnit',
  );
  static const isRequired = GraphQLCategoryDescendantCategoryCategorySpecField(
    name: 'isRequired',
  );
}