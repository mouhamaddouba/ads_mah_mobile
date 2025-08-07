import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/services/statuses_service.dart';

final statusesServiceProvider = Provider.autoDispose<StatusesService>(
  (ref) {
    return StatusesService(
      ref: ref,
    );
  },
);
