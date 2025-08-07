import 'dart:async';

import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/@application/products/presentation/product_variations/view_models/product_variations_Item_view_model.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/addresses_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/utils/products_utils.dart';
import '../../domain/entities/product.dart';
import '../../domain/use_cases/products_get_use_case.dart' as get_use_case;
import '../../providers/products_get_use_case_provider.dart';
import 'ui/product_details_ui_state.dart';

class ProductDetailsController extends AutoDisposeNotifier<ProductDetailsUiState> {
  @override
  ProductDetailsUiState build() {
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

  ProductDetailsUiState _onInit() => ProductDetailsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required String id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      id: id,
    );

    get(
      onFailure: onFailure,
    );
  }

  Future<void> get({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isGetLoading: true,
    );

    final productsGetUseCase = ref.read(
      productsGetUseCaseProvider,
    );

    final addressesService = ref.read(
      addressesServiceProvider,
    );
    final savedAddress = addressesService.savedAddress;


    final result = await productsGetUseCase.call(
      get_use_case.Params(
        id: state.id,
        storeId: null,
        storeBranchId: null,
        includeStore: true,
        shouldCalcDeliveryInfo: true,
        longitude: savedAddress.addressInfo.locationLongitude,
        latitude: savedAddress.addressInfo.locationLatitude,
      ),
    );

    result.fold(
      (Failure failure) async {
        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );



      },
      (DataState<Product> dataState) async {
        final productViewModel = ProductsUtils.prepareViewModels(
          product: dataState.data,
          productVariationId: state.productVariationId,
        );

        final selectedProductVariation = productViewModel.productVariationsItemViewModels?.firstOrNull;

        state = state.copyWith(
          product: dataState.data,
          productViewModel: productViewModel,
          selectedProductVariation: selectedProductVariation,
          imagesUrls: productViewModel.imagesUrls,
          isGetLoading: false,
        );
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
      isGetLoading: true,
    );

    get(
      onFailure: onFailure,
    );
  }

  Future<void> updateSelectedProductVariation({
    required ProductVariationsItemViewModel viewModel,
  }) async {
    state = state.copyWith(
      productViewModel: state.productViewModel.copyWith(
        name: viewModel.sku,
        imagesUrls: viewModel.imagesUrls,
        basePrice: viewModel.price,
        priceOverride: viewModel.priceOverride,
        stockQuantity: viewModel.stockQuantity,
      ),
      // selectedAddOnsViewModels: [],
      selectedProductVariation: viewModel,
      // quantity: 0.0,
      // subTotal: 0.0,
    );

  }





  void updateQuantity({
    required double value,
  }) {
    // Delete item from cart
    if (value == 0) {
      return;
    }

    state = state.copyWith(
      quantity: state.quantity + value,
    );

  }


  void updateNote({
    required String value,
  }) {
    if (value == state.notes) {
      return;
    }

    state = state.copyWith(
      notes: value,
    );
  }

  ///region Private functions

  ///endregion Private functions}
}
