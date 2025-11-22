import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../users_info_service.dart';

final usersInfoServiceProvider = Provider.autoDispose<UsersInfoService>(
  (
    Ref ref,
  ) {
    return UsersInfoService(
      ref: ref,
    );
  },
);