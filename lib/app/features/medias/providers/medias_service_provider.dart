import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/services/medias_service.dart';

final mediasServiceProvider = Provider.autoDispose<MediasService>(
  (ref) {
    return MediasService.getInstance(
      ref: ref,
    );
  },
);
