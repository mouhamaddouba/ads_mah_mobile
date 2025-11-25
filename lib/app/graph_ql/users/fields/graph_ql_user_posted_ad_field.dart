import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserPostedAdField extends GraphQLField {
  const GraphQLUserPostedAdField({
    required super.name,
    super.path = const [
      'postedAds',
    ],
  });

  static const id = GraphQLUserPostedAdField(
    name: 'id',
  );
  static const title = GraphQLUserPostedAdField(
    name: 'title',
  );
  static const price = GraphQLUserPostedAdField(
    name: 'price',
  );
  static const location = GraphQLUserPostedAdField(
    name: 'location',
  );
  static const isFavorited = GraphQLUserPostedAdField(
    name: 'isFavorited',
  );
  static const publishedAt = GraphQLUserPostedAdField(
    name: 'publishedAt',
  );
  static const formattedPublishedAt = GraphQLUserPostedAdField(
    name: 'formattedPublishedAt',
  );
  static const status = GraphQLUserPostedAdField(
    name: 'status',
  );
  static const createdAt = GraphQLUserPostedAdField(
    name: 'createdAt',
  );
}