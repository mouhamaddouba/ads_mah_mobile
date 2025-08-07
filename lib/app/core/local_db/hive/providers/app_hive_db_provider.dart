import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_hive_db.dart';

final appHiveDbProvider = Provider<AppHiveDb>(
  (ref) {
    return AppHiveDb.getInstance();
  },
);
