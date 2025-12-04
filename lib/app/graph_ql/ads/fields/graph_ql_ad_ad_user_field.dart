import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdAdUserField extends GraphQLField {
  const GraphQLAdAdUserField({
    required super.name,
    super.path = const [
      'ads',
      'user',
    ],
  });

  static const username = GraphQLAdAdUserField(
    name: 'username',
  );
  static const profilePic = GraphQLAdAdUserField(
    name: 'profilePic',
  );
}