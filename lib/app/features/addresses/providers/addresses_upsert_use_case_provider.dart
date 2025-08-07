import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/addresses_upsert_use_case.dart';
import 'addresses_repository_provider.dart';

final addressesUpsertUseCaseProvider = Provider.autoDispose<AddressesUpsertUseCase>(
  (ref) {
    final addressesRepository = ref.read(
      addressesRepositoryProvider,
    );

    return AddressesUpsertUseCase(
      repository: addressesRepository,
    );
  },
);
