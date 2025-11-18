import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdRelevantAdBoostField extends GraphQLField {
  const GraphQLAdRelevantAdBoostField({
    required super.name,
    super.path = const [
      'relevantAds',
      'boosts',
    ],
  });

  static const type = GraphQLAdRelevantAdBoostField(
    name: 'type',
  );
}