import 'package:ads_mah_mobile/app/features/addresses/domain/entities/address.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'addresses_service_provider.dart';

final savedAddressProvider = StateProvider<Address>(
  (ref) {
    final addressesService = ref.read(
      addressesServiceProvider,
    );

    return addressesService.savedAddress;
  },
);
