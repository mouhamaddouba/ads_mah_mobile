import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserPostedAdBoostField extends GraphQLField {
  const GraphQLUserPostedAdBoostField({
    required super.name,
    super.path = const [
      'postedAds',
      'boosts',
    ],
  });

  static const type = GraphQLUserPostedAdBoostField(
    name: 'type',
  );
}