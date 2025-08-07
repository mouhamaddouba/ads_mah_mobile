import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/auth_info_change_phone_number_use_case.dart';
import 'auth_info_repository_provider.dart';

final authInfoChangePhoneNumberUseCaseProvider = Provider.autoDispose<AuthInfoChangePhoneNumberUseCase>(
  (ref) {
    final authInfoRepository = ref.read(
      authInfoRepositoryProvider,
    );

    return AuthInfoChangePhoneNumberUseCase(
      repository: authInfoRepository,
    );
  },
);
