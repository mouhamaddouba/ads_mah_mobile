import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/addresses_get_all_use_case.dart';
import 'addresses_repository_provider.dart';

final addressesGetAllUseCaseProvider = Provider.autoDispose<AddressesGetAllUseCase>(
  (ref) {
    final addressesRepository = ref.read(
      addressesRepositoryProvider,
    );

    return AddressesGetAllUseCase(
      repository: addressesRepository,
    );
  },
);
