import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_confirm_use_case.dart';
import 'auth_repository_provider.dart';

final authConfirmUseCaseProvider = Provider.autoDispose<AuthConfirmUseCase>(
  (ref) {
    final authRepository = ref.read(
      authRepositoryProvider,
    );

    return AuthConfirmUseCase(
      repository: authRepository,
    );
  },
);
