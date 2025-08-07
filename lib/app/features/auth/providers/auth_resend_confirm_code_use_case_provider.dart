import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_resend_confirm_code_use_case.dart';
import 'auth_repository_provider.dart';

final authResendConfirmCodeUseCaseProvider = Provider.autoDispose<AuthResendConfirmCodeUseCase>(
  (ref) {
    final authRepository = ref.read(
      authRepositoryProvider,
    );

    return AuthResendConfirmCodeUseCase(
      repository: authRepository,
    );
  },
);
