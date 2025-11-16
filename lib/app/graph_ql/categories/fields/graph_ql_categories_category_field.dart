import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLCategoriesCategoryField extends GraphQLField {
  const GraphQLCategoriesCategoryField({
    required super.name,
  });

  static const id = GraphQLCategoriesCategoryField(
    name: 'id',
  );
  static const title = GraphQLCategoriesCategoryField(
    name: 'title',
  );
  static const imageUrl = GraphQLCategoriesCategoryField(
    name: 'imageUrl',
  );
  static const hierarchyRank = GraphQLCategoriesCategoryField(
    name: 'hierarchyRank',
  );
}