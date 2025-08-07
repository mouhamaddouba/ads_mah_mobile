import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_info_confirm_new_phone_number_use_case.dart';
import 'auth_info_repository_provider.dart';

final authInfoConfirmNewPhoneNumberUseCaseProvider = Provider.autoDispose<AuthInfoConfirmNewPhoneNumberUseCase>(
  (ref) {
    final authInfoRepository = ref.read(
      authInfoRepositoryProvider,
    );

    return AuthInfoConfirmNewPhoneNumberUseCase(
      repository: authInfoRepository,
    );
  },
);
