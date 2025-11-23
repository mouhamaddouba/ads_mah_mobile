import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../complaints_service.dart';

final complaintsServiceProvider = Provider.autoDispose<ComplaintsService>(
  (
    Ref ref,
  ) {
    return ComplaintsService(
      ref: ref,
    );
  },
);