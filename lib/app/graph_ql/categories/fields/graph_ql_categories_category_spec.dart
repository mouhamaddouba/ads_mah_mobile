import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoriesCategorySpec extends GraphQLField {
  const GraphQLCategoriesCategorySpec({
    required super.name,
    super.path = const ['descendantCategories', 'categorySpecs'],
  });

  static const id = GraphQLCategoriesCategorySpec(
    name: 'id',
  );
  static const title = GraphQLCategoriesCategorySpec(
    name: 'title',
  );
  static const adTypes = GraphQLCategoriesCategorySpec(
    name: 'adTypes',
  );
  static const valueType = GraphQLCategoriesCategorySpec(
    name: 'valueType',
  );
  static const valueList = GraphQLCategoriesCategorySpec(
    name: 'valueList',
  );
  static const valueConstraints = GraphQLCategoriesCategorySpec(
    name: 'valueConstraints',
  );
  static const measurementUnit = GraphQLCategoriesCategorySpec(
    name: 'measurementUnit',
  );
  static const isRequired = GraphQLCategoriesCategorySpec(
    name: 'isRequired',
  );
}