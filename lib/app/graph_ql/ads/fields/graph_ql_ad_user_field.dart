import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdUserField extends GraphQLField {
  const GraphQLAdUserField({
    required super.name,
    super.path = const [
      'user',
    ],
  });

  static const id = GraphQLAdUserField(
    name: 'id',
  );
  static const username = GraphQLAdUserField(
    name: 'username',
  );
  static const profilePic = GraphQLAdUserField(
    name: 'profilePic',
  );
  static const memberSince = GraphQLAdUserField(
    name: 'memberSince',
  );
  static const lastSeenAt = GraphQLAdUserField(
    name: 'lastSeenAt',
  );
  static const postedAdCount = GraphQLAdUserField(
    name: 'postedAdCount',
  );
  static const isOnline = GraphQLAdUserField(
    name: 'isOnline',
  );
  static const aggregateRating = GraphQLAdUserField(
    name: 'aggregateRating',
  );
  static const reviewsCount = GraphQLAdUserField(
    name: 'reviewsCount',
  );
}
