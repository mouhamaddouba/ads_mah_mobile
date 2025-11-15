import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ads_service.dart';

final adsServiceProvider = Provider.autoDispose<AdsService>(
  (
    Ref ref,
  ) {
    return AdsService(
      ref: ref,
    );
  },
);