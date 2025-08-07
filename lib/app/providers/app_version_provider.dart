import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/utils/app_package_utils.dart';

final appVersionProvider = FutureProvider.autoDispose<String>(
  (ref) async {
    return await AppPackageUtils.version;
  },
);
