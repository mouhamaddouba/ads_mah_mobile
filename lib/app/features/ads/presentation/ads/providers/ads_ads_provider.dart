import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/ad.dart';

final adsAdsProvider = Provider.autoDispose<List<Ad>?>(
  (ref) => null,
);