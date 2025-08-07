import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../domain/use_cases/auth_login_as_guest_use_case.dart';
import 'auth_repository_provider.dart';

final authLoginAsGuestUseCaseProvider = Provider.autoDispose<AuthLoginAsGuestUseCase>(
  (ref) {
    final authRepository = ref.read(
      authRepositoryProvider,
    );

    return AuthLoginAsGuestUseCase(
      repository: authRepository,
    );
  },
);
