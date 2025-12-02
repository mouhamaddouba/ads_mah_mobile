import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/routing/ads_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/providers/categories_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_sort_type_enum.dart';
import '../../core/values/enums/ad_status_enum.dart';
import '../../core/values/enums/ad_type_enum.dart';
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
    required List<AdSortTypeEnum> allowedSortTypes,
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
    required void Function(
      int adId,
      bool newIsFavorited,
    )? onAdFavoriteToggled,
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
      allowedSortTypes: allowedSortTypes,
      isWithFilter: isWithFilter,
      isWithCategoryTitleFilter: isWithCategoryTitleFilter,
      isWithLocationFilter: isWithLocationFilter,
      isWithBoostsTags: isWithBoostsTags,
      isWithFavorite: isWithFavorite,
      isWithGoToSearch: isWithGoToSearch,
      isShowOnlyFavorited: isShowOnlyFavorited,
      title: title,
      onAdFavoriteToggled: onAdFavoriteToggled,
    );

    if (ads != null) {
      updateAds(
        ads: ads,
      );
      await onSuccess(
        '',
      );

      if (state.isWithFilter) {
        await _getAllCategories(
          onSuccess: onSuccess,
          onFailure: onFailure,
        );
      }

      return;
    }

    await Future.wait([
      if (state.isWithFilter)
        _getAllCategories(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
      _getAllAds(
        categoryId: categoryId!,
        status: status!,
        onSuccess: onSuccess,
        onFailure: onFailure,
      ),
    ]);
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

  Future<void> _getAllCategories({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final categoriesService = ref.read(
      categoriesServiceProvider,
    );
    final allCategories = await categoriesService.getAll(
      parentCategoryIdParameter: null,
      allFields: true,
      categoryImageUrlField: false,
      descendantCategoryImageUrlField: false,
    );
    allCategories.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingCategories: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Category> categories,
      ) async {
        final categoryIdToCategory = _mapCategoryIdToCategory(
          categories,
        );
        //
        // final categorySpecIdToCategorySpec = _mapCategorySpecIdToCategorySpec();
        //
        // final categoryIdToSiblingsIds = _mapCategoryIdToSiblingsIds(
        //   categories,
        // );

        state = state.copyWith(
          isLoadingCategories: false,
          categories: categories,
          categoryIdToCategory: categoryIdToCategory,
          // categorySpecIdToCategorySpec: categorySpecIdToCategorySpec,
          // categoryIdToSiblingsIds: categoryIdToSiblingsIds,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Map<int, Category> _mapCategoryIdToCategory(
    List<Category> categories,
  ) {
    final categoryIdToCategory = <int, Category>{};

    for (final category in categories) {
      categoryIdToCategory[category.id!] = category;
      if (category.children != null && category.children!.isNotEmpty) {
        _mapCategoryIdToCategory(
          category.children!,
        );
      }
    }

    return categoryIdToCategory;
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

  void updateAds({
    required List<Ad> ads,
  }) {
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
  }

  void updateIsLoadingAdViewModels({
    required bool isLoadingAdViewModels,
  }) {
    if (state.isLoadingAdViewModels == isLoadingAdViewModels) {
      return;
    }

    state = state.copyWith(
      isLoadingAdViewModels: isLoadingAdViewModels,
    );
  }

  void removeAds({
    required List<Ad> ads,
  }) {
    final updatedOccurrences = {
      ...state.adCategoryTitleToAdOccurrences,
    };

    bool isCategorySelectedAndEmpty = false;

    for (final ad in ads) {
      final adCategory = ad.category?.title;

      if (adCategory != null) {
        updatedOccurrences.update(
          adCategory,
          (
            int currentCategoryOccurrences,
          ) {
            return currentCategoryOccurrences - 1;
          },
          ifAbsent: () => 0,
        );

        if (updatedOccurrences[adCategory] == 0) {
          if (state.selectedCategoryTitleFilter == adCategory) {
            isCategorySelectedAndEmpty = true;
          }

          updatedOccurrences.remove(
            adCategory,
          );
        }
      }
    }

    final removedIds = ads
        .map(
          (
            Ad ad,
          ) =>
              ad.id ?? -2,
        )
        .toList();

    state = state.copyWith(
      adCategoryTitleToAdOccurrences: updatedOccurrences,
      viewModels: [
        ...state.viewModels
          ..removeWhere(
            (
              AdViewModel viewModel,
            ) {
              return removedIds.contains(
                viewModel.data.id,
              );
            },
          ),
      ],
    );

    if (isCategorySelectedAndEmpty) {
      // Filter is included in this method
      updateSelectedCategoryTitleFilter(
        categoryTitle: '',
      );
    } else {
      _filter();
    }
  }

  void addAds({
    required List<Ad> ads,
  }) {
    final updatedOccurrences = {
      ...state.adCategoryTitleToAdOccurrences,
    };

    for (final ad in ads) {
      final adCategory = ad.category?.title;

      if (adCategory != null) {
        updatedOccurrences.update(
          adCategory,
          (
            int currentCategoryOccurrences,
          ) {
            return currentCategoryOccurrences + 1;
          },
          ifAbsent: () => 1,
        );
      }
    }

    state = state.copyWith(
      adCategoryTitleToAdOccurrences: updatedOccurrences,
      viewModels: [
        ...state.viewModels,
        ...ads.map(
          (
            Ad ad,
          ) {
            return AdViewModel(
              data: ad,
            );
          },
        ),
      ],
    );

    _filter();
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
    required Ad ad,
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
      ad.id!,
    )) {
      return;
    }

    state = state.copyWith(
      currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
        ..add(
          ad.id!,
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
      adId: ad.id!,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
            ..remove(
              ad.id!,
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
            ad.id!: !currentIsFavorited,
          };

          final viewModel = state.viewModels.firstWhere(
            (
              AdViewModel viewModel,
            ) {
              return viewModel.data.id == ad.id;
            },
          );

          final viewModelIndex = state.viewModels.indexWhere(
            (
              AdViewModel viewModel,
            ) {
              return viewModel.data.id == ad.id;
            },
          );

          state = state.copyWith(
            currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
              ..remove(
                ad.id!,
              ),
            viewModels: [...state.viewModels]..[viewModelIndex] = AdViewModel(
                data: viewModel.data.copyWith(
                  isFavorited: !currentIsFavorited,
                ),
              ),
          );

          await onSuccess(
            '',
          );

          state.onAdFavoriteToggled?.call(
            ad.id!,
            !currentIsFavorited,
          );
        }
        if (!isSuccess) {
          state = state.copyWith(
            currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
              ..remove(
                ad.id!,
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
      filteredViewModels: [
        ...searchedAndSortedAndFilteredByCategory,
      ],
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

          if (sortType == AdSortTypeEnum.saveLatest) {
            final aCreatedAt = a.data.createdAt;
            final bCreatedAt = b.data.createdAt;

            if (aCreatedAt == null && bCreatedAt == null) {
              return 0;
            }
            if (aCreatedAt != null && bCreatedAt == null) {
              return 1;
            }
            if (bCreatedAt != null && aCreatedAt == null) {
              return -1;
            }

            return bCreatedAt!.compareTo(
              aCreatedAt!,
            );
          }

          if (sortType == AdSortTypeEnum.saveOldest) {
            final aCreatedAt = a.data.createdAt;
            final bCreatedAt = b.data.createdAt;

            if (aCreatedAt == null && bCreatedAt == null) {
              return 0;
            }
            if (aCreatedAt != null && bCreatedAt == null) {
              return -1;
            }
            if (bCreatedAt != null && aCreatedAt == null) {
              return 1;
            }

            return aCreatedAt!.compareTo(
              bCreatedAt!,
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

  void updateSelectedAdTypesFilter({
    required AdTypeEnum adType,
  }) {
    if (state.selectedAdTypesFilter.contains(
      adType,
    )) {
      state = state.copyWith(
        selectedAdTypesFilter: {
          ...state.selectedAdTypesFilter,
        }..remove(
            adType,
          ),
      );
      return;
    }

    state = state.copyWith(
      selectedAdTypesFilter: {
        ...state.selectedAdTypesFilter,
      }..add(
          adType,
        ),
    );
  }

  void updateSelectedCategory({
    required Category category,
  }) {
    if (category == state.selectedCategoryLevelToCategory[category.hierarchyRank]) {
      return;
    }

    final current = Map<int, Category>.from(
      state.selectedCategoryLevelToCategory,
    );

    if (category.id == Category.chooseCategoryObjId) {
      current.remove(
        category.hierarchyRank,
      );
    }
    if (category.id != Category.chooseCategoryObjId) {
      current[category.hierarchyRank!] = category;
    }

    current.removeWhere(
      (
        int hierarchyRank,
        Category _,
      ) =>
          hierarchyRank > category.hierarchyRank!,
    );

    state = state.copyWith(
      selectedCategoryLevelToCategory: current,
    );

    // print(state.selectedCategoryLevelToCategory);
  }

  void updateSelectedAdSortTypeFilter({
    required AdSortTypeEnum adSortType,
  }) {
    state = state.copyWith(
      selectedAdSortTypeFilter: adSortType,
    );
  }

  void updateSelectedAdMinPriceFilter({
    required String price,
  }) {
    state = state.copyWith(
      selectedAdMinPriceFilter: price,
    );
  }

  void updateSelectedAdMaxPriceFilter({
    required String price,
  }) {
    state = state.copyWith(
      selectedAdMaxPriceFilter: price,
    );
  }

  ///endregion Events
}