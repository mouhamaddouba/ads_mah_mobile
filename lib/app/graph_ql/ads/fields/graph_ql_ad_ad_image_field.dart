import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdAdImageField extends GraphQLField {
  const GraphQLAdAdImageField({
    required super.name,
    super.path = const [
      'ads',
      'image',
    ],
  });

  static const uri = GraphQLAdAdImageField(
    name: 'uri',
  );
}