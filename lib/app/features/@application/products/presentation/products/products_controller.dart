import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/@application/products/core/utils/products_utils.dart';
import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/product.dart';
import 'package:ads_mah_mobile/app/features/@application/products/domain/use_cases/products_get_all_use_case.dart' as products_get_all;
import 'package:ads_mah_mobile/app/features/@application/products/presentation/products/view_models/product_get_all_view_model.dart';
import 'package:ads_mah_mobile/app/features/@application/products/providers/products_get_all_use_case_provider.dart';
import 'package:ads_mah_mobile/app/features/addresses/domain/entities/address.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/addresses_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/products_ui_state.dart';

class ProductsController extends AutoDisposeNotifier<ProductsUiState> {
  @override
  ProductsUiState build() {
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

  ProductsUiState _onInit() => ProductsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required bool withAppBar,
    required bool? isFavorite,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    final savedAddress = _getSavedAddress();

    state = state.copyWith(
      categories: [],
      category: Category.defaultObj(),
      withAppBar: withAppBar,
      isFavorite: isFavorite,
      longitude: savedAddress.addressInfo.locationLongitude,
      latitude: savedAddress.addressInfo.locationLatitude,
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
    final productsGetAllUseCase = ref.read(
      productsGetAllUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: !state.isPaging,
    );

    // var categoriesIds = '';
    //
    // final selectedCategories = state.selectedCategories;
    // final emptySelectedCategoriesCondition = selectedCategories.isEmpty;
    // final containsAllObjectsCondition = selectedCategories.firstOrNull?.id.isEmpty ?? false;
    //
    // if (!emptySelectedCategoriesCondition && !containsAllObjectsCondition) {
    //   categoriesIds = state.selectedCategories.ids.joinedString;
    // } else {
    //   categoriesIds = state.category.id;
    // }

    final result = await productsGetAllUseCase.call(
      products_get_all.Params(
        pageSize: state.paging.pageSize,
        pageNumber: state.paging.pageNumber,
        withPaging: state.paging.withPaging,
        search: state.search,
        includeStore: true,
        shouldCalcDeliveryInfo: true,
        storeId: null,
        storeBranchId: null,
        onlyWithoutStore: false,
        // categoriesIds: state.isFavorite == true ? null : state.category.id,
        categoriesIds: '',
        longitude: state.longitude,
        latitude: state.latitude,
        isFavorite: state.isFavorite,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
          isPaging: false,
          viewModels: [],
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<List<Product>> dataState) async {
        if (dataState.failure != null) {
          await onFailure(
            dataState.failure?.message ?? '',
            DialogTypeEnum.warning,
          );
        }

        if (dataState is DoneState) {
          List<ProductGetAllViewModel> newDataList = [];

          if (state.paging.nextPage != -1) {
            newDataList = state.viewModels;
          }

          final newViewModels = ProductsUtils.prepareProductGetAllViewModels(
            products: dataState.data,
          );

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

  void refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    final savedAddress = _getSavedAddress();

    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
      viewModels: ProductGetAllViewModel.defaultObj().mockData,
      longitude: savedAddress.addressInfo.locationLongitude,
      latitude: savedAddress.addressInfo.locationLatitude,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void updateSearch({
    required String value,
  }) {
    if (value == state.search) {
      return;
    }

    state = state.copyWith(
      search: value,
    );
  }

  void toggleIsShowMap() {
    state = state.copyWith(
      isShowMap: !state.isShowMap,
    );
  }

  void search({
    required String? value,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      search: value ?? '',
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void clearSearch({
    required TextEditingController controller,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.search.isEmpty) {
      return;
    }

    state = state.copyWith(
      search: '',
    );

    controller.clear();

    getAll(
      onFailure: onFailure,
    );
  }

  void updateCategory({
    required Category? category,
  }) {
    if (category == null) {
      return;
    }

    state = state.copyWith(
      category: category,
      viewModels: [],
    );
  }

  ///endregion Events

  ///region Private functions

  Address _getSavedAddress() {
    final addressesService = ref.read(
      addressesServiceProvider,
    );
    return addressesService.savedAddress;
  }

  ///endregion Private functions
}