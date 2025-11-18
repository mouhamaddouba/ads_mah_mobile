import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdRelevantAdField extends GraphQLField {
  const GraphQLAdRelevantAdField({
    required super.name,
    super.path = const [
      'relevantAds',
    ],
  });

  static const id = GraphQLAdRelevantAdField(
    name: 'id',
  );
  static const title = GraphQLAdRelevantAdField(
    name: 'title',
  );
  static const price = GraphQLAdRelevantAdField(
    name: 'price',
  );
  static const location = GraphQLAdRelevantAdField(
    name: 'location',
  );
  static const isFavorited = GraphQLAdRelevantAdField(
    name: 'isFavorited',
  );
  static const formattedPublishedAt = GraphQLAdRelevantAdField(
    name: 'formattedPublishedAt',
  );
}