import 'package:hooks_riverpod/hooks_riverpod.dart';

final usersInfoFollowChangesTrackingProvider = StateProvider.autoDispose<Map<int, bool>>(
  (
    Ref ref,
  ) {
    return {};
  },
);