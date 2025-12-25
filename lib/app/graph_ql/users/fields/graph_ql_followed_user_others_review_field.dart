import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLFollowedUserOthersReviewField extends GraphQLField {
  const GraphQLFollowedUserOthersReviewField({
    required super.name,
    super.path = const [
      'othersReviews',
    ],
  });

  static const rating = GraphQLFollowedUserOthersReviewField(
    name: 'rating',
  );
  static const text = GraphQLFollowedUserOthersReviewField(
    name: 'text',
  );
  static const createdAt = GraphQLFollowedUserOthersReviewField(
    name: 'createdAt',
  );
}