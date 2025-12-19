import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdCategoryField extends GraphQLField {
  const GraphQLAdCategoryField({
    required super.name,
    super.path = const [
      'category',
    ],
  });

  static const id = GraphQLAdCategoryField(
    name: 'id',
  );
  static const title = GraphQLAdCategoryField(
    name: 'title',
  );
  static const hierarchyRank = GraphQLAdCategoryField(
    name: 'hierarchyRank',
  );
}