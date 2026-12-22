import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_info_logout_use_case.dart';
import 'auth_info_repository_provider.dart';

final authInfoLogoutUseCaseProvider = Provider.autoDispose<AuthInfoLogoutUseCase>(
  (ref) {
    final authInfoRepository = ref.read(
      authInfoRepositoryProvider,
    );

    return AuthInfoLogoutUseCase(
      repository: authInfoRepository,
    );
  },
);
