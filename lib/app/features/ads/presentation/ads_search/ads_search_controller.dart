import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_type_enum.dart';
import '../../core/values/enums/ads_sort_type_enum.dart';
import '../../domain/entities/ad.dart';
import '../../providers/ads_service_provider.dart';
import 'ui/ads_search_ui_state.dart';

class AdsSearchController extends AutoDisposeNotifier<AdsSearchUiState> {
  @override
  AdsSearchUiState build() {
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

  AdsSearchUiState _onInit() => AdsSearchUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    await Future.wait(
      [],
    );
  }

  Future<void> getAllFilteredAds({
    required int offset,
    int? categoryId,
    required AdTypeEnum adType,
    required AdsSortTypeEnum sortType,
    double? minPrice,
    double? maxPrice,
    required Future<void> Function(
      String message,
      int? adsCount,
      List<Ad> filteredAds,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoadingFilteredAds: true,
    );

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.getAllFiltered(
      offset: offset,
      categoryId: categoryId,
      adType: adType,
      sortType: sortType,
      minPrice: minPrice,
      maxPrice: maxPrice,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingFilteredAds: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        Tuple2<int?, List<Ad>> adsCountAndFilteredAds,
      ) async {
        state = state.copyWith(
          isLoadingFilteredAds: false,
        );

        await onSuccess(
          '',
          adsCountAndFilteredAds.value1,
          adsCountAndFilteredAds.value2,
        );
      },
    );
  }

  ///endregion Events
}