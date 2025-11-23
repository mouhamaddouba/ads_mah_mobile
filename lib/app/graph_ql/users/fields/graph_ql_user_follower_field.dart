import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserFollowerField extends GraphQLField {
  const GraphQLUserFollowerField({
    required super.name,
    super.path = const [
      'followers',
    ],
  });

  static const id = GraphQLUserFollowerField(
    name: 'id',
  );
}