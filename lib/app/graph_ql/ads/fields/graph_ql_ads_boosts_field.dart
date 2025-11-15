import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdsBoostsField extends GraphQLField {
  const GraphQLAdsBoostsField({
    required super.name,
    super.path = const [
      'boosts',
    ],
  });

  static const type = GraphQLAdsBoostsField(
    name: 'type',
  );
}