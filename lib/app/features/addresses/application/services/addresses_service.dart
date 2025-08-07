import 'dart:convert';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/utils/app_location_utils.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/address_info.dart';

import '../../core/constants/addresses_constants.dart';
import '../../domain/entities/address.dart';
import '../../providers/saved_address_provider.dart';

class AddressesService {
  final Ref ref;

  AddressesService({
    required this.ref,
  });

  Future<void> init() async {
    if (savedAddress.isCurrentLocation) {
      final currentAddressToSave = await currentAddress;

      await save(
        address: currentAddressToSave,
      );

      return;
    }
  }

  Future<void> save({
    required Address address,
  }) async {
    final jsonData = address.toJson();

    final jsonString = jsonEncode(
      jsonData,
    );

    final appStorage = ref.read(
      appStorageProvider,
    );
    await appStorage.write<String>(
      key: AppStorageKeys.address,
      value: jsonString,
    );

    final savedAddress = ref.read(
      savedAddressProvider.notifier,
    );
    savedAddress.state = address;
  }

  Address get savedAddress {
    final appStorage = ref.read(
      appStorageProvider,
    );
    final jsonString = appStorage.read<String?>(
      key: AppStorageKeys.address,
      defaultValue: null,
    );

    if (jsonString == null) {
      return Address.defaultObj().copyWith(
        id: AddressesConstants.currentLocationId,
      );
    }

    final jsonData = jsonDecode(
      jsonString,
    );

    return Address.fromJson(
      jsonData,
    );
  }

  Future<Address> get currentAddress async {
    final currentLocation = await AppLocationUtils.getCurrentLocationPosition();

    return Address(
      id: AddressesConstants.currentLocationId,
      addressInfo: AddressInfo(
        title: AddressesConstants.currentLocation,
        locationLongitude: currentLocation.longitude,
        locationLatitude: currentLocation.latitude,
        streetName: '',
        buildingName: '',
        floor: '',
      ),
    );
  }

  Future<void> updateSavedAddress({
    required String id,
    required Address addressToSave,
  }) async {
    if (id == savedAddress.id) {
      await save(
        address: addressToSave,
      );
    }
  }
}
