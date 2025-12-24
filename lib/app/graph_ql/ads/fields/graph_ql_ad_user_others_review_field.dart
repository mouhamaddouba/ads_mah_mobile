import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdUserOthersReviewField extends GraphQLField {
  const GraphQLAdUserOthersReviewField({
    required super.name,
    super.path = const [
      'user',
      'othersReviews',
    ],
  });

  static const rating = GraphQLAdUserOthersReviewField(
    name: 'rating',
  );
  static const text = GraphQLAdUserOthersReviewField(
    name: 'text',
  );
  static const createdAt = GraphQLAdUserOthersReviewField(
    name: 'createdAt',
  );
}