import 'package:permission_handler/permission_handler.dart';

import '../log/app_log_utils.dart';

class AppPermissionsUtils {
  static Future<bool> requestPermissions({
    required List<Permission> permissions,
  }) async {
    var isAllGranted = true;

    for (var permission in permissions) {
      final status = await _requestPermission(
        permission: permission,
      );

      if (!status.isGranted) {
        isAllGranted = false;

        AppLogUtils.errorLog(
          message: '${permission.toString()} not granted',
        );

        break;
      }
    }

    return isAllGranted;
  }

  static Future<PermissionStatus> _requestPermission({
    required Permission permission,
  }) async {
    var status = await permission.status;

    if (!status.isGranted) {
      status = await permission.request();
    }

    return status;
  }
}
