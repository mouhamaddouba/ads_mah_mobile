import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdField extends GraphQLField {
  const GraphQLAdField({
    required super.name,
  });

  static const totalCount = GraphQLAdField(
    name: 'totalCount',
  );
  static const id = GraphQLAdField(
    name: 'id',
  );
  static const existingChatId = GraphQLAdField(
    name: 'existingChatId',
  );
  static const title = GraphQLAdField(
    name: 'title',
  );
  static const price = GraphQLAdField(
    name: 'price',
  );
  static const type = GraphQLAdField(
    name: 'type',
  );
  static const location = GraphQLAdField(
    name: 'location',
  );
  static const description = GraphQLAdField(
    name: 'description',
  );
  static const status = GraphQLAdField(
    name: 'status',
  );
  static const isFavorited = GraphQLAdField(
    name: 'isFavorited',
  );
  static const favoritesCount = GraphQLAdField(
    name: 'favoritesCount',
  );
  static const views = GraphQLAdField(
    name: 'views',
  );
  static const publishedAt = GraphQLAdField(
    name: 'publishedAt',
  );
  static const formattedPublishedAt = GraphQLAdField(
    name: 'formattedPublishedAt',
  );
  static const createdAt = GraphQLAdField(
    name: 'createdAt',
  );
  static const formattedCreatedAt = GraphQLAdField(
    name: 'formattedCreatedAt',
  );
}