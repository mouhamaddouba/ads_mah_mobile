import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdsCategoryField extends GraphQLField {
  const GraphQLAdsCategoryField({
    required super.name,
    super.path = const [
      'category',
    ],
  });

  static const id = GraphQLAdsCategoryField(
    name: 'id',
  );
  static const title = GraphQLAdsCategoryField(
    name: 'title',
  );
}