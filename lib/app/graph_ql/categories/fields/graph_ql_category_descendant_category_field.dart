import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoryDescendantCategoryField extends GraphQLField {
  const GraphQLCategoryDescendantCategoryField({
    required super.name,
    super.path = const [
      'descendantCategories',
    ],
  });

  static const id = GraphQLCategoryDescendantCategoryField(
    name: 'id',
  );
  static const parentCategoryId = GraphQLCategoryDescendantCategoryField(
    name: 'parentCategoryId',
  );
  static const title = GraphQLCategoryDescendantCategoryField(
    name: 'title',
  );
  static const imageUrl = GraphQLCategoryDescendantCategoryField(
    name: 'imageUrl',
  );
  static const hierarchyRank = GraphQLCategoryDescendantCategoryField(
    name: 'hierarchyRank',
  );
}