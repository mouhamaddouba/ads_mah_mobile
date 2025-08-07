import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/auth_next_step_service.dart';

final authNextStepServiceProvider = Provider.autoDispose<AuthNextStepService>(
  (ref) {
    return AuthNextStepService(
      ref: ref,
    );
  },
);
