import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdAdCategoryField extends GraphQLField {
  const GraphQLAdAdCategoryField({
    required super.name,
    super.path = const ['ads', 'category',],
  });

  static const title = GraphQLAdAdCategoryField(
    name: 'title',
  );
}