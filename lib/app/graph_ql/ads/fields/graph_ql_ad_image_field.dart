import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdImageField extends GraphQLField {
  const GraphQLAdImageField({
    required super.name,
    super.path = const [
      'images',
    ],
  });

  static const uri = GraphQLAdImageField(
    name: 'uri',
  );
}