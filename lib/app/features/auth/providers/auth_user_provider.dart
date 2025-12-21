import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'auth_service_provider.dart';

final authUserProvider = FutureProvider<AuthUserData?>(
  (
    Ref ref,
  ) async {
    final authService = ref.read(
      authServiceProvider,
    );

    return await authService.user;
  },
);