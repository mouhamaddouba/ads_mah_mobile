import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/auth_service.dart';

final authServiceProvider = Provider.autoDispose<AuthService>(
  (ref) {
    return AuthService(
      ref: ref,
    );
  },
);
