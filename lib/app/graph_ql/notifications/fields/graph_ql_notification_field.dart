import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLNotificationField extends GraphQLField {
  const GraphQLNotificationField({
    required super.name,
  });

  static const id = GraphQLNotificationField(
    name: 'id',
  );
  static const title = GraphQLNotificationField(
    name: 'title',
  );
  static const description = GraphQLNotificationField(
    name: 'description',
  );
  static const actionUrl = GraphQLNotificationField(
    name: 'actionUrl',
  );
  static const imageUrl = GraphQLNotificationField(
    name: 'imageUrl',
  );
}