import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserOthersReviewField extends GraphQLField {
  const GraphQLUserOthersReviewField({
    required super.name,
    super.path = const [
      'othersReviews',
    ],
  });

  static const rating = GraphQLUserOthersReviewField(
    name: 'rating',
  );
  static const text = GraphQLUserOthersReviewField(
    name: 'text',
  );
  static const createdAt = GraphQLUserOthersReviewField(
    name: 'createdAt',
  );
}