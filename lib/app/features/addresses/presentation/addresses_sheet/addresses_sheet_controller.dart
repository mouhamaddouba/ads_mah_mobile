import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/ui/addresses_sheet_ui_state.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/view_models/address_view_model.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/addresses_delete_use_case_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/address.dart';
import '../../domain/use_cases/addresses_delete_use_case.dart' as addresses_delete;
import '../../domain/use_cases/addresses_get_all_use_case.dart';
import '../../providers/addresses_get_all_use_case_provider.dart';
import '../../providers/addresses_service_provider.dart';
// import '../../domain/use_cases/addresses_delete_use_case.dart ';

class AddressesSheetController extends AutoDisposeNotifier<AddressesSheetUiState> {
  @override
  AddressesSheetUiState build() {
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

  AddressesSheetUiState _onInit() => AddressesSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required String id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      viewModels: AddressViewModel.defaultObj().mockData,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void getPage({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.isPaging || state.paging.nextPage == -1 || state.isLoading) {
      return;
    }

    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: state.paging.nextPage,
      ),
      isPaging: true,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void getAll({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final addressesGetAllUseCase = ref.read(
      addressesGetAllUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: !state.isPaging,
    );

    final result = await addressesGetAllUseCase.call(
      Params(
        pageSize: state.paging.pageSize,
        pageNumber: state.paging.pageNumber,
        withPaging: state.paging.withPaging,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          viewModels: [],
          isLoading: false,
          isPaging: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<List<Address>> dataState) async {
        if (dataState.failure != null) {
          await onFailure(
            dataState.failure?.message ?? '',
            DialogTypeEnum.warning,
          );
        }

        if (dataState is DoneState) {
          List<AddressViewModel> newDataList = [];

          if (state.paging.nextPage != -1) {
            newDataList = state.viewModels;
          }

          final newViewModels = <AddressViewModel>[];

          final addressesService = ref.read(
            addressesServiceProvider,
          );
          final savedAddress = addressesService.savedAddress;
          final currentAddress = await addressesService.currentAddress;

          newDataList.insert(
            0,
            AddressViewModel(
              data: currentAddress,
              isSelected: savedAddress.isCurrentLocation,
            ),
          );

          dataState.data.map(
            (element) {
              newViewModels.add(
                AddressViewModel(
                  data: element,
                  isSelected: savedAddress.id == element.id,
                ),
              );
            },
          ).toList();

          newDataList.addAll(
            newViewModels,
          );

          state = state.copyWith(
            viewModels: newDataList,
            paging: dataState.paging,
            isLoading: false,
            isPaging: false,
          );
        }
      },
    );
  }

  void refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
      viewModels: AddressViewModel.defaultObj().mockData,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  Future<void> delete({
    required String id,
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

    final useCase = ref.read(
      addressesDeleteUseCaseProvider,
    );

    final result = await useCase.call(
      addresses_delete.Params(
        id: id,
      ),
    );
    await result.fold(
      (Failure failure) async {
        ref.hideLoading();
      },
      (DataState<Unit> dataState) async {
        final addressesService = ref.read(
          addressesServiceProvider,
        );
        final currentAddress = await addressesService.currentAddress;
        await addressesService.updateSavedAddress(
          id: id,
          addressToSave: currentAddress,
        );

        ref.hideLoading();

        onSuccess(
          dataState.message.isNullOrEmpty ? localizations.operationIsDone : dataState.message!,
        );

        refresh(
          onFailure: onFailure,
        );
      },
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions}
}
