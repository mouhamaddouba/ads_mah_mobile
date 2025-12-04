import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLAdAdField extends GraphQLField {
  const GraphQLAdAdField({
    required super.name,
    super.path = const [
      'ads',
    ],
  });

  static const id = GraphQLAdAdField(
    name: 'id',
  );
  static const title = GraphQLAdAdField(
    name: 'title',
  );
  static const price = GraphQLAdAdField(
    name: 'price',
  );
  static const location = GraphQLAdAdField(
    name: 'location',
  );
  static const status = GraphQLAdAdField(
    name: 'status',
  );
  static const isFavorited = GraphQLAdAdField(
    name: 'isFavorited',
  );
  static const formattedPublishedAt = GraphQLAdAdField(
    name: 'formattedPublishedAt',
  );
}