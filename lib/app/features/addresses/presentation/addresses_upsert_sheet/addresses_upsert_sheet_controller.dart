import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_upsert_sheet/ui/addresses_upsert_sheet_ui_state.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/address_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../l10n/providers/app_localizations_provider.dart';
import '../../domain/entities/address.dart';
import '../../domain/use_cases/addresses_get_use_case.dart' as addresses_get_use_case;
import '../../domain/use_cases/addresses_upsert_use_case.dart' as addresses_upsert_use_case;
import '../../providers/addresses_get_use_case_provider.dart';
import '../../providers/addresses_service_provider.dart';
import '../../providers/addresses_upsert_use_case_provider.dart';

class AddressesUpsertSheetController extends AutoDisposeNotifier<AddressesUpsertSheetUiState> {
  @override
  AddressesUpsertSheetUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  AddressesUpsertSheetUiState _onInit() => AddressesUpsertSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Address address,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      address: address,
    );

    if (state.address.id.isNotEmpty) {
      get(
        onFailure: onFailure,
      );
    }
  }

  void get({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final addressesGetUseCase = ref.read(
      addressesGetUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: true,
    );

    final result = await addressesGetUseCase.call(
      addresses_get_use_case.Params(
        id: state.address.id,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Address> dataState) async {
        state = state.copyWith(
          isLoading: false,
          address: dataState.data,
        );
      },
    );
  }

  Future<void> upsert({
    required Address address,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function(
      String message,
    ) onSuccess,
  }) async {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    ref.showLoading(
      title: localizations.pleaseWait,
    );

    final addressesUpsertUseCase = ref.read(
      addressesUpsertUseCaseProvider,
    );

    final result = await addressesUpsertUseCase.call(
      addresses_upsert_use_case.Params(
        id: address.id,
        title: address.addressInfo.title,
        locationLongitude: address.addressInfo.locationLongitude,
        locationLatitude: address.addressInfo.locationLatitude,
        streetName: address.addressInfo.streetName,
        buildingName: address.addressInfo.buildingName,
        floor: address.addressInfo.floor,
      ),
    );

    await result.fold(
      (Failure failure) async {
        ref.hideLoading();

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Address> dataState) async {
        final addressesService = ref.read(
          addressesServiceProvider,
        );
        await addressesService.updateSavedAddress(
          id: dataState.data.id,
          addressToSave: dataState.data,
        );

        ref.hideLoading();

        onSuccess(
          dataState.message.isNullOrEmpty ? localizations.operationIsDone : dataState.message!,
        );
      },
    );
  }

  void updateAddressInfo({
    required AddressInfo? value,
  }) {
    if (value == state.address.addressInfo) {
      return;
    }

    state = state.copyWith(
      address: Address(
        id: state.address.id,
        addressInfo: value!,
      ),
    );
  }
}

///endregion Events

///region Private functions

///endregion Private functions}
