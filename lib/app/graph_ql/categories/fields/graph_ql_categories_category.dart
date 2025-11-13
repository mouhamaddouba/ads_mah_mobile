import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoriesCategory extends GraphQLField {
  const GraphQLCategoriesCategory({
    required super.name,
  });

  static const id = GraphQLCategoriesCategory(
    name: 'id',
  );
  static const title = GraphQLCategoriesCategory(
    name: 'title',
  );
  static const hierarchyRank = GraphQLCategoriesCategory(
    name: 'hierarchyRank',
  );
}