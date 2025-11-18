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
}