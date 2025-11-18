import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdUserFollowerField extends GraphQLField {
  const GraphQLAdUserFollowerField({
    required super.name,
    super.path = const [
      'user',
      'followers',
    ],
  });

  static const id = GraphQLAdUserFollowerField(
    name: 'id',
  );
}