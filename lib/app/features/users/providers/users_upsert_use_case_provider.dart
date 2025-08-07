import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/users_update_fcm_token_use_case.dart';
import 'users_repository_provider.dart';

final usersUpdateFcmTokenUseCaseProvider = Provider.autoDispose<UsersUpdateFcmTokenUseCase>(
  (ref) {
    final usersRepository = ref.read(
      usersRepositoryProvider,
    );

    return UsersUpdateFcmTokenUseCase(
      repository: usersRepository,
    );
  },
);
