import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdUserOthersReviewUserField extends GraphQLField {
  const GraphQLAdUserOthersReviewUserField({
    required super.name,
    super.path = const [
      'user',
      'othersReviews',
      'user',
    ],
  });

  static const username = GraphQLAdUserOthersReviewUserField(
    name: 'username',
  );
}