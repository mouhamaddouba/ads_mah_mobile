import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserPostedAdImageField extends GraphQLField {
  const GraphQLUserPostedAdImageField({
    required super.name,
    super.path = const [
      'postedAds',
      'image',
    ],
  });

  static const uri = GraphQLUserPostedAdImageField(
    name: 'uri',
  );
}