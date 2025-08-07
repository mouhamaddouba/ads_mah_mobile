import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_reset_password_use_case.dart';
import 'auth_repository_provider.dart';

final authResetPasswordUseCaseProvider = Provider.autoDispose<AuthResetPasswordUseCase>(
  (ref) {
    final authRepository = ref.read(
      authRepositoryProvider,
    );

    return AuthResetPasswordUseCase(
      repository: authRepository,
    );
  },
);
