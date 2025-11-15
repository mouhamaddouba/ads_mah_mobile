import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdsAdField extends GraphQLField {
  const GraphQLAdsAdField({
    required super.name,
  });

  static const id = GraphQLAdsAdField(
    name: 'id',
  );
  static const title = GraphQLAdsAdField(
    name: 'title',
  );
  static const price = GraphQLAdsAdField(
    name: 'price',
  );
  static const location = GraphQLAdsAdField(
    name: 'location',
  );
  static const status = GraphQLAdsAdField(
    name: 'status',
  );
  static const isFavorited = GraphQLAdsAdField(
    name: 'isFavorited',
  );
  static const formattedPublishedAt = GraphQLAdsAdField(
    name: 'formattedPublishedAt',
  );
}