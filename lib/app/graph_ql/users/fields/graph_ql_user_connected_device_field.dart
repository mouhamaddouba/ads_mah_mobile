import 'package:ads_mah_mobile/app/graph_ql/graph_ql_field.dart';

class GraphQLUserConnectedDeviceField extends GraphQLField {
  const GraphQLUserConnectedDeviceField({
    required super.name,
    super.path = const [
      'connectedDevices',
    ],
  });

  static const id = GraphQLUserConnectedDeviceField(
    name: 'id',
  );
  static const deviceType = GraphQLUserConnectedDeviceField(
    name: 'deviceType',
  );
  static const sessionTitle = GraphQLUserConnectedDeviceField(
    name: 'sessionTitle',
  );
  static const additionalInfo = GraphQLUserConnectedDeviceField(
    name: 'additionalInfo',
  );
  static const isCurrent = GraphQLUserConnectedDeviceField(
    name: 'isCurrent',
  );
}