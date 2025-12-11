import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserOthersReviewUserField extends GraphQLField {
  const GraphQLUserOthersReviewUserField({
    required super.name,
    super.path = const [
      'othersReviews',
      'user',
    ],
  });

  static const username = GraphQLUserOthersReviewUserField(
    name: 'username',
  );
}