import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdAreaField extends GraphQLField {
  const GraphQLAdAreaField({
    required super.name,
    super.path = const [
      'area',
    ],
  });

  static const id = GraphQLAdAreaField(
    name: 'id',
  );
  static const nameField = GraphQLAdAreaField(
    name: 'name',
  );
}
