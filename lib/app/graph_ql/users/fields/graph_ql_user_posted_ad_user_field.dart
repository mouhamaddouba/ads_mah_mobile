import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserPostedAdUserField extends GraphQLField {
  const GraphQLUserPostedAdUserField({
    required super.name,
    super.path = const [
      'postedAds',
      'user',
    ],
  });

  static const id = GraphQLUserPostedAdUserField(
    name: 'id',
  );
}