import '../graph_ql_field.dart';
import 'fields/graph_ql_notification_field.dart';

class GraphQLNotificationsQueries {
  static String announcements() {
    // Fields
    final fields = <GraphQLField>[];

    // Announcement
    fields.add(GraphQLNotificationField.id);
    fields.add(GraphQLNotificationField.title);
    fields.add(GraphQLNotificationField.description);
    fields.add(GraphQLNotificationField.actionUrl);
    fields.add(GraphQLNotificationField.imageUrl);

    final selectedFields = GraphQLField.buildSelectionSet(
      fields: fields,
    );

    return '''
query announcements {
  announcements {
$selectedFields
  }
}''';
  }
}