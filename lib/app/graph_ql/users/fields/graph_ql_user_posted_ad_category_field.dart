import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserPostedAdCategoryField extends GraphQLField {
  const GraphQLUserPostedAdCategoryField({
    required super.name,
    super.path = const [
      'postedAds',
      'category',
    ],
  });

  static const id = GraphQLUserPostedAdCategoryField(
    name: 'id',
  );
  static const parentCategoryId = GraphQLUserPostedAdCategoryField(
    name: 'parentCategoryId',
  );
  static const title = GraphQLUserPostedAdCategoryField(
    name: 'title',
  );
}