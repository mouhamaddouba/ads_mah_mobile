import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoriesDescendantCategory extends GraphQLField {
  const GraphQLCategoriesDescendantCategory({
    required super.name,
    super.path = const [
      'descendantCategories',
    ],
  });

  static const id = GraphQLCategoriesDescendantCategory(
    name: 'id',
  );
  static const title = GraphQLCategoriesDescendantCategory(
    name: 'title',
  );
  static const hierarchyRank = GraphQLCategoriesDescendantCategory(
    name: 'hierarchyRank',
  );
}