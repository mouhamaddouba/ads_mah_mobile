import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserField extends GraphQLField {
  const GraphQLUserField({
    required super.name,
  });

  static const id = GraphQLUserField(
    name: 'id',
  );
  static const username = GraphQLUserField(
    name: 'username',
  );
  static const bio = GraphQLUserField(
    name: 'bio',
  );
  static const profilePic = GraphQLUserField(
    name: 'profilePic',
  );
  static const address = GraphQLUserField(
    name: 'address',
  );
  static const isOnline = GraphQLUserField(
    name: 'isOnline',
  );
  static const lastSeenAt = GraphQLUserField(
    name: 'lastSeenAt',
  );
  static const memberSince = GraphQLUserField(
    name: 'memberSince',
  );
  static const postedAdCount = GraphQLUserField(
    name: 'postedAdCount',
  );
  static const aggregateRating = GraphQLUserField(
    name: 'aggregateRating',
  );
}