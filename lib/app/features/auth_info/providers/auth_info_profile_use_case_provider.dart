import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_info_profile_use_case.dart';
import 'auth_info_repository_provider.dart';

final authInfoProfileUseCaseProvider = Provider.autoDispose<AuthInfoProfileUseCase>(
  (ref) {
    final authInfoRepository = ref.read(
      authInfoRepositoryProvider,
    );

    return AuthInfoProfileUseCase(
      repository: authInfoRepository,
    );
  },
);
