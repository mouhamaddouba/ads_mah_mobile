import 'package:ads_mah_mobile/app/features/addresses/application/services/addresses_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final addressesServiceProvider = Provider.autoDispose<AddressesService>(
  (ref) {
    return AddressesService(
      ref: ref,
    );
  },
);
