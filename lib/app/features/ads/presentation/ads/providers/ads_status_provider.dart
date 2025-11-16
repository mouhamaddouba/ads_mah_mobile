import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/ad_status_enum.dart';

final adsStatusProvider = Provider.autoDispose<AdStatusEnum>(
  (
    Ref ref,
  ) =>
      throw UnimplementedError(),
);