import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdGovernorateField extends GraphQLField {
  const GraphQLAdGovernorateField({
    required super.name,
    super.path = const [
      'governorate',
    ],
  });

  static const id = GraphQLAdGovernorateField(
    name: 'id',
  );
  static const nameField = GraphQLAdGovernorateField(
    name: 'name',
  );
}
