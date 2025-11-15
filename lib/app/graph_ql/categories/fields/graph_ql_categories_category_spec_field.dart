import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoriesCategorySpecField extends GraphQLField {
  const GraphQLCategoriesCategorySpecField({
    required super.name,
    super.path = const [
      'descendantCategories',
      'categorySpecs',
    ],
  });

  static const id = GraphQLCategoriesCategorySpecField(
    name: 'id',
  );
  static const title = GraphQLCategoriesCategorySpecField(
    name: 'title',
  );
  static const featuredAsChildCategory = GraphQLCategoriesCategorySpecField(
    name: 'featuredAsChildCategory',
  );
  static const adTypes = GraphQLCategoriesCategorySpecField(
    name: 'adTypes',
  );
  static const valueType = GraphQLCategoriesCategorySpecField(
    name: 'valueType',
  );
  static const valueList = GraphQLCategoriesCategorySpecField(
    name: 'valueList',
  );
  static const valueConstraints = GraphQLCategoriesCategorySpecField(
    name: 'valueConstraints',
  );
  static const measurementUnit = GraphQLCategoriesCategorySpecField(
    name: 'measurementUnit',
  );
  static const isRequired = GraphQLCategoriesCategorySpecField(
    name: 'isRequired',
  );
}