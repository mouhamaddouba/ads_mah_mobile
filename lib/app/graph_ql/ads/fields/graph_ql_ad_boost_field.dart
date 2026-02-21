import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdBoostField extends GraphQLField {
  const GraphQLAdBoostField({
    required super.name,
    super.path = const [
      'boosts',
    ],
  });

  static const type = GraphQLAdBoostField(
    name: 'type',
  );
  static const timeout = GraphQLAdBoostField(
    name: 'timeout',
  );
  static const enabled = GraphQLAdBoostField(
    name: 'enabled',
  );
  static const createdAt = GraphQLAdBoostField(
    name: 'createdAt',
  );
}
