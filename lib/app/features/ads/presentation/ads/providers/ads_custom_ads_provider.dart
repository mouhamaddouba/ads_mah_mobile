import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/ad.dart';

final adsCustomAdsProvider = Provider.autoDispose<List<Ad>?>(
  (
    Ref ref,
  ) =>
      null,
);