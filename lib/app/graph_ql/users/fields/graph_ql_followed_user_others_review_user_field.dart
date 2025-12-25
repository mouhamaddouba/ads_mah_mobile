import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLFollowedUserOthersReviewUserField extends GraphQLField {
  const GraphQLFollowedUserOthersReviewUserField({
    required super.name,
    super.path = const [
      'othersReviews',
      'user',
    ],
  });

  static const username = GraphQLFollowedUserOthersReviewUserField(
    name: 'username',
  );
}