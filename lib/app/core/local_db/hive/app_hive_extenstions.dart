import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:path/path.dart' /* if (dart.library.html) 'src/stub/path.dart'*/ as path_helper;
import 'package:path_provider/path_provider.dart';

import 'values/constants/app_hive_constants.dart';

extension AppHiveExtensions on HiveInterface {
  Future<void> initHiveInAppDirectory({
    int? userId,
  }) async {
    if (kIsWeb) return;

    final appDirectory = await getApplicationSupportDirectory();

    var userDirectory = '';
    if (userId != null) {
      userDirectory = path_helper.join(
        AppConstants.usersToken,
        '$userId',
      );
    }

    var path = path_helper.join(
      appDirectory.path,
      AppConstants.appToken,
      AppConstants.dbToken,
      userDirectory,
    );

    AppHiveConstants.path = path;

    init(
      path,
    );
  }
}
