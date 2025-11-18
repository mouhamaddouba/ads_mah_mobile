import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdRelevantAdImageField extends GraphQLField {
  const GraphQLAdRelevantAdImageField({
    required super.name,
    super.path = const [
      'relevantAds',
      'images',
    ],
  });

  static const uri = GraphQLAdRelevantAdImageField(
    name: 'uri',
  );
}