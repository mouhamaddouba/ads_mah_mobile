import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdCategoryParentCategoryField extends GraphQLField {
  const GraphQLAdCategoryParentCategoryField({
    required super.name,
    super.path = const [
      'category',
      'parentCategory',
    ],
  });

  static const id = GraphQLAdCategoryParentCategoryField(
    name: 'id',
  );
  static const title = GraphQLAdCategoryParentCategoryField(
    name: 'title',
  );
}