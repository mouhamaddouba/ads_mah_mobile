import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/@application/reviews/providers/reviews_delete_use_case_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import '../../core/constants/enums/reviews_type_enum.dart';
import '../../domain/entities/review.dart';
import '../../domain/entities/reviews_delete.dart';
import '../../providers/reviews_get_all_use_case_provider.dart';
import '../../domain/use_cases/reviews_get_all_use_case.dart' as get_all_use_case;
import '../../domain/use_cases/reviews_delete_use_case.dart' as delete_use_case;
import 'ui/reviews_ui_state.dart';
import 'view_models/review_view_model.dart';

class ReviewsController extends AutoDisposeNotifier<ReviewsUiState> {
  @override
  ReviewsUiState build() {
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

  ReviewsUiState _onInit() => ReviewsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events
  void afterViewReady({
    required String title,
    required String type,
    required String? orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
    required bool onlyMine,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      title: title,
      type: type,
      orderId: orderId,
      storeId: storeId,
      productId: productId,
      productVariationId: productVariationId,
      deliveryUserId: deliveryUserId,
      onlyMine: onlyMine,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void updateState({
    required ReviewsUiState newState,
  }) {
    state = newState;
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
      viewModels: ReviewViewModel.defaultObj().mockData,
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
    final reviewsGetAllUseCase = ref.read(
      reviewsGetAllUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: !state.isPaging,
    );

    final result = await reviewsGetAllUseCase.call(
      get_all_use_case.Params(
        pageSize: state.paging.pageSize,
        pageNumber: state.paging.pageNumber,
        withPaging: state.paging.withPaging,
        type: state.type,
        orderId: state.orderId,
        storeId: state.storeId,
        productId: state.productId,
        productVariationId: state.productVariationId,
        deliveryUserId: state.deliveryUserId,
        onlyMine: state.onlyMine,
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
      (DataState<List<Review>> dataState) async {
        if (dataState.failure != null) {
          await onFailure(
            dataState.failure?.message ?? '',
            DialogTypeEnum.warning,
          );
        }

        if (dataState is DoneState) {
          List<ReviewViewModel> newDataList = [];

          if (state.paging.nextPage != -1) {
            newDataList = state.viewModels;
          }

          final newViewModels = <ReviewViewModel>[];

          final authService = ref.read(
            authServiceProvider,
          );
          final userId = await authService.id;

          dataState.data.map(
            (element) async {
              newViewModels.add(
                ReviewViewModel(
                  data: element,
                  canDelete: element.user?.id == userId,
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

  void delete({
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
      reviewsDeleteUseCaseProvider,
    );

    final result = await useCase.call(
      delete_use_case.Params(
        id: id,
      ),
    );
    await result.fold(
      (Failure failure) async {
        ref.hideLoading();
      },
      (DataState<ReviewsDelete> dataState) async {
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

  ///endregion Private functions
}
