import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdSpecCategorySpecField extends GraphQLField {
  const GraphQLAdSpecCategorySpecField({
    required super.name,
    super.path = const [
      'specs',
      'categorySpec',
    ],
  });

  static const id = GraphQLAdSpecCategorySpecField(
    name: 'id',
  );
  static const title = GraphQLAdSpecCategorySpecField(
    name: 'title',
  );
  static const valueType = GraphQLAdSpecCategorySpecField(
    name: 'valueType',
  );
  static const measurementUnit = GraphQLAdSpecCategorySpecField(
    name: 'measurementUnit',
  );
}