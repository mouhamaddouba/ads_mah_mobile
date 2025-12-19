import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdSpecField extends GraphQLField {
  const GraphQLAdSpecField({
    required super.name,
    super.path = const [
      'specs',
    ],
  });

  static const value = GraphQLAdSpecField(
    name: 'value',
  );
  static const categorySpecId = GraphQLAdSpecField(
    name: 'categorySpecId',
  );
}