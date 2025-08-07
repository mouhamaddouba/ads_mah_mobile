import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_forgot_password_use_case.dart';
import 'auth_repository_provider.dart';

final authForgotPasswordUseCaseProvider = Provider.autoDispose<AuthForgotPasswordUseCase>(
  (ref) {
    final authRepository = ref.read(
      authRepositoryProvider,
    );

    return AuthForgotPasswordUseCase(
      repository: authRepository,
    );
  },
);
