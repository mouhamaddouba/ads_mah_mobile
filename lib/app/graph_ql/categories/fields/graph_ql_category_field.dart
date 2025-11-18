import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoryField extends GraphQLField {
  const GraphQLCategoryField({
    required super.name,
  });

  static const id = GraphQLCategoryField(
    name: 'id',
  );
  static const title = GraphQLCategoryField(
    name: 'title',
  );
  static const imageUrl = GraphQLCategoryField(
    name: 'imageUrl',
  );
  static const hierarchyRank = GraphQLCategoryField(
    name: 'hierarchyRank',
  );
}