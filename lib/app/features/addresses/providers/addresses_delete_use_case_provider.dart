import 'package:ads_mah_mobile/app/features/addresses/domain/use_cases/addresses_delete_use_case.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'addresses_repository_provider.dart';

final addressesDeleteUseCaseProvider = Provider.autoDispose<AddressesDeleteUseCase>(
  (ref) {
    final addressesRepository = ref.read(
      addressesRepositoryProvider,
    );

    return AddressesDeleteUseCase(
      repository: addressesRepository,
    );
  },
);
