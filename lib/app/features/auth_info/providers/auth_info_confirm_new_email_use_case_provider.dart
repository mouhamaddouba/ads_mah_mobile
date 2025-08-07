import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_info_confirm_new_email_use_case.dart';
import 'auth_info_repository_provider.dart';

final authInfoConfirmNewEmailUseCaseProvider = Provider.autoDispose<AuthInfoConfirmNewEmailUseCase>(
  (ref) {
    final authInfoRepository = ref.read(
      authInfoRepositoryProvider,
    );

    return AuthInfoConfirmNewEmailUseCase(
      repository: authInfoRepository,
    );
  },
);
