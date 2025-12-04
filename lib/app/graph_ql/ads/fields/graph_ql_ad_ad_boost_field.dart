import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdAdBoostField extends GraphQLField {
  const GraphQLAdAdBoostField({
    required super.name,
    super.path = const [
      'ads',
      'boosts',
    ],
  });

  static const type = GraphQLAdAdBoostField(
    name: 'type',
  );
}