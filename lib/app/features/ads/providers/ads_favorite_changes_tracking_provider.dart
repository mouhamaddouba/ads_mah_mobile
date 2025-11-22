import 'package:hooks_riverpod/hooks_riverpod.dart';

final adsFavoriteChangesTrackingProvider = StateProvider.autoDispose<Map<int, bool>>(
  (
    Ref ref,
  ) {
    return {};
  },
);