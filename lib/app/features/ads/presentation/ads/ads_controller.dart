import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/routing/ads_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_sort_type_enum.dart';
import '../../core/values/enums/ad_status_enum.dart';
import '../../core/values/enums/ad_widget_variation_enum.dart';
import '../../domain/entities/ad.dart';
import '../../providers/ads_favorite_changes_tracking_provider.dart';
import '../../providers/ads_service_provider.dart';
import 'ui/ads_ui_state.dart';
import 'view_models/ad_view_model.dart';

class AdsController extends AutoDisposeNotifier<AdsUiState> {
  @override
  AdsUiState build() {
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

  AdsUiState _onInit() => AdsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required AdWidgetVariationEnum widgetVariation,
    required bool isWithAdTitleSearch,
    required bool isWithSort,
    required bool isWithFilter,
    required bool isWithCategoryTitleFilter,
    required bool isWithLocationFilter,
    required bool isWithBoostsTags,
    required bool isWithFavorite,
    required bool isWithGoToSearch,
    required bool isShowOnlyFavorited,
    required String? title,
    required int? categoryId,
    required AdStatusEnum? status,
    required List<Ad>? ads,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    // Could merge it into copyWith of ads array case and getAd by id case
    state = state.copyWith(
      widgetVariation: widgetVariation,
      isWithAdTitleSearch: isWithAdTitleSearch,
      isWithSort: isWithSort,
      isWithFilter: isWithFilter,
      isWithCategoryTitleFilter: isWithCategoryTitleFilter,
      isWithLocationFilter: isWithLocationFilter,
      isWithBoostsTags: isWithBoostsTags,
      isWithFavorite: isWithFavorite,
      isWithGoToSearch: isWithGoToSearch,
      isShowOnlyFavorited: isShowOnlyFavorited,
      title: title,
    );

    if (ads != null) {
      final adViewModels = ads.map(
        (
          Ad ad,
        ) {
          return AdViewModel(
            data: ad,
          );
        },
      ).toList();

      final sortedViewModels = _getSortedViewModels(
        sortType: state.sortType,
        viewModels: adViewModels,
      );

      state = state.copyWith(
        isLoadingAdViewModels: false,
        viewModels: [
          ...sortedViewModels,
        ],
        filteredViewModels: [
          ...sortedViewModels,
        ],
        adCategoryTitleToAdOccurrences: _getAdCategoryTitleToAdOccurrences(
          ads: ads,
        ),
      );

      await onSuccess(
        '',
      );
      return;
    }

    await _getAllAds(
      categoryId: categoryId!,
      status: status!,
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  void toAdDetails({
    required int adId,
  }) async {
    final result = await ref.toAdDetails(
      adId: adId,
    );

    final adsFavoriteChangesTrackingNotifier = ref.read(
      adsFavoriteChangesTrackingProvider.notifier,
    );

    if (result != null) {
      adsFavoriteChangesTrackingNotifier.state = {
        ...result,
      };
    }
  }

  Future<void> _getAllAds({
    required int categoryId,
    required AdStatusEnum status,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.getAll(
      categoryIdParameter: categoryId,
      statusParameter: status,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingAdViewModels: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Ad> ads,
      ) async {
        final adViewModels = ads.map(
          (
            Ad ad,
          ) {
            return AdViewModel(
              data: ad,
            );
          },
        ).toList();

        state = state.copyWith(
          isLoadingAdViewModels: false,
          viewModels: [
            ...adViewModels,
          ],
          filteredViewModels: [
            ..._getSortedViewModels(
              sortType: state.sortType,
              viewModels: adViewModels,
            ),
          ],
          adCategoryTitleToAdOccurrences: _getAdCategoryTitleToAdOccurrences(
            ads: ads,
          ),
        );

        updateSortType(
          sortType: state.sortType,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Map<String, int> _getAdCategoryTitleToAdOccurrences({
    required List<Ad> ads,
  }) {
    final adCategoryTitleToAdOccurrences = <String, int>{};

    for (final ad in ads) {
      final title = ad.category?.title;

      if (title == null) {
        continue;
      }

      adCategoryTitleToAdOccurrences.update(
        title,
        (
          int count,
        ) =>
            count + 1,
        ifAbsent: () => 1,
      );
    }
    return adCategoryTitleToAdOccurrences;
  }

  Future<void> toggleFavorite({
    required int adId,
    required bool currentIsFavorited,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.currentAdIdsBeingFavoriteToggled.contains(
      adId,
    )) {
      return;
    }

    state = state.copyWith(
      currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
        ..add(
          adId,
        ),
    );

    final authService = ref.read(
      authServiceProvider,
    );
    final authUser = await authService.user;
    final userId = authUser?.id ?? -1;

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.toggleFavorite(
      userId: userId,
      adId: adId,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
            ..remove(
              adId,
            ),
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (isSuccess) {
          final adsFavoriteChangesTrackingNotifier = ref.read(
            adsFavoriteChangesTrackingProvider.notifier,
          );
          adsFavoriteChangesTrackingNotifier.state = {
            ...adsFavoriteChangesTrackingNotifier.state,
            adId: !currentIsFavorited,
          };

          state = state.copyWith(
            currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
              ..remove(
                adId,
              ),
          );

          await onSuccess(
            '',
          );
        }
        if (!isSuccess) {
          state = state.copyWith(
            currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
              ..remove(
                adId,
              ),
          );

          await onFailure(
            'Error toggling ad favorite',
            DialogTypeEnum.error,
          );
        }
      },
    );
  }

  void updateSortType({
    required AdSortTypeEnum sortType,
  }) {
    state = state.copyWith(
      sortType: sortType,
    );
    _filter();
  }

  void updateSearchText({
    required String searchText,
  }) {
    state = state.copyWith(
      searchText: searchText,
    );
    _filter();
  }

  void updateSelectedCategoryTitleFilter({
    required String categoryTitle,
  }) {
    if (state.selectedCategoryTitleFilter == categoryTitle) {
      state = state.copyWith(
        selectedCategoryTitleFilter: '',
      );
    } else {
      state = state.copyWith(
        selectedCategoryTitleFilter: categoryTitle,
      );
    }

    _filter();
  }

  void _filter() {
    final sorted = _getSortedViewModels(
      sortType: state.sortType,
      viewModels: state.viewModels,
    );
    final searchedAndSorted = _getSearchedViewModels(
      searchText: state.searchText,
      viewModels: sorted,
    );
    final searchedAndSortedAndFilteredByCategory = _getFilteredViewModelsByCategory(
      categoryTitle: state.selectedCategoryTitleFilter,
      viewModels: searchedAndSorted,
    );

    state = state.copyWith(
      filteredViewModels: searchedAndSortedAndFilteredByCategory,
    );
  }

  List<AdViewModel> _getSortedViewModels({
    required AdSortTypeEnum sortType,
    required List<AdViewModel> viewModels,
  }) {
    return viewModels
      ..sort(
        (a, b) {
          if (sortType == AdSortTypeEnum.latest) {
            final aPublishedAt = a.data.publishedAt;
            final bPublishedAt = b.data.publishedAt;

            if (aPublishedAt == null && bPublishedAt == null) {
              return 0;
            }
            if (aPublishedAt != null && bPublishedAt == null) {
              return 1;
            }
            if (bPublishedAt != null && aPublishedAt == null) {
              return -1;
            }

            return bPublishedAt!.compareTo(
              aPublishedAt!,
            );
          }

          if (sortType == AdSortTypeEnum.oldest) {
            final aPublishedAt = a.data.publishedAt;
            final bPublishedAt = b.data.publishedAt;

            if (aPublishedAt == null && bPublishedAt == null) {
              return 0;
            }
            if (aPublishedAt != null && bPublishedAt == null) {
              return -1;
            }
            if (bPublishedAt != null && aPublishedAt == null) {
              return 1;
            }

            return aPublishedAt!.compareTo(
              bPublishedAt!,
            );
          }

          if (sortType == AdSortTypeEnum.priceAscending) {
            final aPrice = a.data.price;
            final bPrice = b.data.price;

            if (aPrice == null && bPrice == null) {
              return 0;
            }
            if (aPrice != null && bPrice == null) {
              return 1;
            }
            if (bPrice != null && aPrice == null) {
              return -1;
            }

            return aPrice!.compareTo(
              bPrice!,
            );
          }

          if (sortType == AdSortTypeEnum.priceDescending) {
            final aPrice = a.data.price;
            final bPrice = b.data.price;

            if (aPrice == null && bPrice == null) {
              return 0;
            }
            if (aPrice != null && bPrice == null) {
              return -1;
            }
            if (bPrice != null && aPrice == null) {
              return 1;
            }

            return bPrice!.compareTo(
              aPrice!,
            );
          }

          return 0;
        },
      );
  }

  List<AdViewModel> _getSearchedViewModels({
    required String searchText,
    required List<AdViewModel> viewModels,
  }) {
    final text = searchText.trim().toLowerCase();

    if (text.isEmpty) {
      return viewModels;
    }

    final searched = viewModels.where(
      (
        AdViewModel viewModel,
      ) {
        final title = viewModel.data.title?.toLowerCase() ?? '';

        return title.contains(
          text,
        );
      },
    ).toList();

    return searched;
  }

  List<AdViewModel> _getFilteredViewModelsByCategory({
    required String categoryTitle,
    required List<AdViewModel> viewModels,
  }) {
    if (categoryTitle.isEmpty) {
      return viewModels;
    }

    final filteredByCategory = viewModels.where(
      (
        AdViewModel viewModel,
      ) {
        final viewModelCategoryTitle = viewModel.data.category?.title;

        return viewModelCategoryTitle == categoryTitle;
      },
    ).toList();

    return filteredByCategory;
  }

  ///endregion Events
}