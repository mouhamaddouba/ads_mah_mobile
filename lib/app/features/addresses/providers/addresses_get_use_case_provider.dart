import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/addresses_get_use_case.dart';
import 'addresses_repository_provider.dart';

final addressesGetUseCaseProvider = Provider.autoDispose<AddressesGetUseCase>(
  (ref) {
    final addressesRepository = ref.read(
      addressesRepositoryProvider,
    );

    return AddressesGetUseCase(
      repository: addressesRepository,
    );
  },
);
