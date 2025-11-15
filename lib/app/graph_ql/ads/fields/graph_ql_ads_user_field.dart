import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdsUserField extends GraphQLField {
  const GraphQLAdsUserField({
    required super.name,
    super.path = const [
      'user',
    ],
  });

  static const username = GraphQLAdsUserField(
    name: 'username',
  );
  static const profilePic = GraphQLAdsUserField(
    name: 'profilePic',
  );
}