import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoriesDescendantCategoryField extends GraphQLField {
  const GraphQLCategoriesDescendantCategoryField({
    required super.name,
    super.path = const [
      'descendantCategories',
    ],
  });

  static const id = GraphQLCategoriesDescendantCategoryField(
    name: 'id',
  );
  static const title = GraphQLCategoriesDescendantCategoryField(
    name: 'title',
  );
  static const imageUrl = GraphQLCategoriesDescendantCategoryField(
    name: 'imageUrl',
  );
  static const hierarchyRank = GraphQLCategoriesDescendantCategoryField(
    name: 'hierarchyRank',
  );
}