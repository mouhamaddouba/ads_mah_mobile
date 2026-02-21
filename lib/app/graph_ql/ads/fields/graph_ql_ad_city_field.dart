import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdCityField extends GraphQLField {
  const GraphQLAdCityField({
    required super.name,
    super.path = const [
      'city',
    ],
  });

  static const id = GraphQLAdCityField(
    name: 'id',
  );
  static const nameField = GraphQLAdCityField(
    name: 'name',
  );
}
