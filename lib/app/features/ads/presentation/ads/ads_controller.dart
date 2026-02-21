import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/routing/ads_routing.dart';
import 'package:ads_mah_mobile/app/features/ads/providers/ads_delete_changes_tracking_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_status_enum.dart';
import '../../core/values/enums/ad_widget_variation_enum.dart';
import '../../core/values/enums/ads_sort_type_enum.dart';
import '../../core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import '../../domain/entities/ad.dart';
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

    ref.listen(
      adsDeleteChangesTrackingProvider,
      (
        Map<int, bool>? previous,
        Map<int, bool>? next,
      ) async {
        await handleAdsDeleteChange(
          previous: previous,
          next: next,
        );
      },
    );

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
    // required bool isWithSelection,
    required bool isWithAdTitleSearch,
    required bool isWithSort,
    required List<AdsSortTypeEnum> allowedSortTypes,
    required int? adsCount,
    required bool isWithAutomaticAdsCount,
    required bool isTitleBeforeAds,
    required bool isWithFilter,
    required List<String>? activeFilters,
    required bool isWithCategoryTitleFilter,
    required bool isWithAddressFilter,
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
    final void Function(
      int categoryId,
    )? onGoToSearch,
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
      // isWithSelection: isWithSelection,
      isWithAdTitleSearch: isWithAdTitleSearch,
      isWithSort: isWithSort,
      allowedSortTypes: allowedSortTypes,
      adsCount: adsCount,
      isWithAutomaticAdsCount: isWithAutomaticAdsCount,
      isTitleBeforeAds: isTitleBeforeAds,
      isWithFilter: isWithFilter,
      activeFilters: activeFilters,
      isWithCategoryTitleFilter: isWithCategoryTitleFilter,
      isWithAddressFilter: isWithAddressFilter,
      isWithBoostsTags: isWithBoostsTags,
      isWithFavorite: isWithFavorite,
      isWithGoToSearch: isWithGoToSearch,
      isShowOnlyFavorited: isShowOnlyFavorited,
      title: title,
      onAdFavoriteToggled: onAdFavoriteToggled,
      onGoToSearch: onGoToSearch,
    );

    if (ads != null) {
      updateAds(
        ads: ads,
      );
      await onSuccess(
        '',
      );

      if (state.isWithFilter) {
        // await _getAllCategories(
        //   onSuccess: onSuccess,
        //   onFailure: onFailure,
        // );
      }

      return;
    }

    await Future.wait(
      [
        // if (state.isWithFilter)
        // _getAllCategories(
        //   onSuccess: onSuccess,
        //   onFailure: onFailure,
        // ),
        if (categoryId != null)
          _getAllAdsOfCategory(
            categoryId: categoryId,
            status: status!,
            onSuccess: onSuccess,
            onFailure: onFailure,
          ),
      ],
    );
  }

  void toAdsSearch({
    required int categoryId,
  }) {
    ref.adsToAdsSearch(
      categoryId: categoryId,
    );
  }

  void toAdDetails({
    required int adId,
  }) {
    ref.adsToAdDetails(
      adId: adId,
    );
  }

  Future<void> handleAdsDeleteChange({
    Map<int, bool>? previous,
    Map<int, bool>? next,
  }) async {
    // AppPrintUtils.appPrint(previous);
    // AppPrintUtils.appPrint(next);

    if (previous == next) {
      return;
    }
    if (next == null || previous == null) {
      return;
    }

    final withoutDuplicates = {
      ...next,
    }..removeWhere(
        (
          int adId,
          bool isDeleted,
        ) {
          final isNotChanged = previous[adId] == isDeleted;

          return isNotChanged;
        },
      );

    // AppPrintUtils.appPrint('without duplicates $withoutDuplicates');

    // Nothing changed
    if (withoutDuplicates.isEmpty) {
      return;
    }

    final deletedIds = withoutDuplicates.entries.where(
      (
        MapEntry<int, bool> entry,
      ) {
        final isDeleted = entry.value == true;

        return isDeleted;
      },
    ).map(
      (
        MapEntry<int, bool> entry,
      ) {
        return entry.key;
      },
    ).toList();

    // AppPrintUtils.appPrint('deleted ids $deletedIds');

    if (deletedIds.isNotEmpty) {
      removeAds(
        adIds: deletedIds,
      );
      // AppPrintUtils.appPrint('deleted');
    }
  }

  Future<void> _getAllAdsOfCategory({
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
    // ref.updateLastSeenStatus();

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.getAll(
      categoryIdParameterValue: categoryId,
      statusParameterValue: status,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingAdViewModels: false,
          viewModels: [],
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

  void updateTitle({
    required String? title,
  }) {
    state = state.copyWith(
      title: title,
    );
  }

  void updateActiveFilters({
    required List<String>? activeFilters,
  }) {
    state = state.copyWith(
      activeFilters: [
        ...activeFilters ?? [],
      ],
    );
  }

  void updateAdsCount({
    required int? adsCount,
  }) {
    state = state.copyWith(
      adsCount: adsCount,
    );
  }

  void updateAds({
    required List<Ad> ads,
  }) {
    // ref.updateLastSeenStatus();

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
    List<Ad>? ads,
    List<int>? adIds,
  }) {
    final removedAds = ads ??
        [...state.viewModels].map(
          (
            AdViewModel viewModel,
          ) {
            return viewModel.data;
          },
        ).where(
          (
            Ad ad,
          ) {
            return adIds!.contains(ad.id!);
          },
        ).toList();

    // ref.updateLastSeenStatus();

    final updatedOccurrences = {
      ...state.adCategoryTitleToAdOccurrences,
    };

    bool isCategorySelectedAndEmpty = false;

    for (final ad in removedAds) {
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

    final removedIds = removedAds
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
    // ref.updateLastSeenStatus();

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
    Future<void> Function()? onStart,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.adsToLogin();

      return;
    }

    if (state.currentAdIdsBeingFavoriteToggled.contains(
      ad.id!,
    )) {
      return;
    }

    await onStart?.call();

    state = state.copyWith(
      currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
        ..add(
          ad.id!,
        ),
    );

    final authUser = await authService.user;
    final userId = authUser?.id ?? -1;

    final adsService = ref.read(
      adsServiceProvider,
    );

    final result = await adsService.toggleFavorite(
      userId: userId,
      adId: ad.id!,
      currentIsFavorited: currentIsFavorited,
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
    required AdsSortTypeEnum sortType,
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
      currentSelectedAdIds: {},
      filteredViewModels: [
        ...searchedAndSortedAndFilteredByCategory,
      ],
    );
  }

  List<AdViewModel> _getSortedViewModels({
    required AdsSortTypeEnum sortType,
    required List<AdViewModel> viewModels,
  }) {
    return viewModels
      ..sort(
        (a, b) {
          if (sortType == AdsSortTypeEnum.latest) {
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

          if (sortType == AdsSortTypeEnum.oldest) {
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

          if (sortType == AdsSortTypeEnum.saveLatest) {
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

          if (sortType == AdsSortTypeEnum.saveOldest) {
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

          if (sortType == AdsSortTypeEnum.priceAscending) {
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

          if (sortType == AdsSortTypeEnum.priceDescending) {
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

  void toggleSelectAllAds() {
    // Change to view models instead of filtered view models if needed
    final allIds = state.filteredViewModels.map(
      (
        AdViewModel model,
      ) {
        return model.data.id!;
      },
    ).toSet();

    final isAllSelected = state.isAllAdsSelected;

    state = state.copyWith(
      currentSelectedAdIds: isAllSelected ? {} : allIds,
    );
  }

  void toggleSelectAd({
    required int id,
  }) {
    final isSelected = state.currentSelectedAdIds.contains(
      id,
    );

    if (isSelected) {
      state = state.copyWith(
        currentSelectedAdIds: {
          ...state.currentSelectedAdIds,
        }..remove(
            id,
          ),
      );

      return;
    }

    state = state.copyWith(
      currentSelectedAdIds: {
        ...state.currentSelectedAdIds,
        id,
      },
    );
  }

  Future<void> pauseAllSelectedAds({
    required Future<void> Function(
      String message,
    ) onFinish,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final selectedAds = state.selectedAds;

    await toggleAdsStatuses(
      ads: selectedAds,
      multipleAdsNewStatus: AdStatusEnum.paused,
      onFinish: onFinish,
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  Future<void> resumeAllSelectedAds({
    required Future<void> Function(
      String message,
    ) onFinish,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final selectedAds = state.selectedAds;

    await toggleAdsStatuses(
      ads: selectedAds,
      multipleAdsNewStatus: AdStatusEnum.published,
      onFinish: onFinish,
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  Future<void> deleteAllSelectedAds({
    required Future<void> Function(
      String message,
    ) onFinish,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final selectedAds = state.selectedAds;

    await deleteAds(
      ads: selectedAds,
      onFinish: onFinish,
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  Future<void> toggleAdsStatuses({
    required List<Ad> ads,
    AdStatusEnum? multipleAdsNewStatus,
    required Future<void> Function(
      String message,
    ) onFinish,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final List<Ad> adsWithoutRedundantStatusToggle = multipleAdsNewStatus == null
        ? ads
        : state.adsWithoutRedundantStatusToggle(
            specificAds: ads,
            multipleAdsNewStatus: multipleAdsNewStatus,
          );

    final adIdsWithoutRedundantStatusToggle = adsWithoutRedundantStatusToggle.map(
      (
        Ad ad,
      ) {
        return ad.id!;
      },
    ).toList();

    if (state.currentAdIdsBeingStatusToggled.containsAll(
      adIdsWithoutRedundantStatusToggle,
    )) {
      return;
    }

    state = state.copyWith(
      currentAdIdsBeingStatusToggled: state.currentAdIdsBeingStatusToggled
        ..addAll(
          adIdsWithoutRedundantStatusToggle,
        ),
    );

    final adsService = ref.read(
      adsServiceProvider,
    );

    int successfulTogglesCount = 0;

    await Future.wait(
      [
        for (final ad in adsWithoutRedundantStatusToggle)
          () async {
            final result = await adsService.toggleAdStatus(
              ad: ad,
            );
            result.fold(
              (
                Failure failure,
              ) async {
                state = state.copyWith(
                  currentAdIdsBeingStatusToggled: state.currentAdIdsBeingStatusToggled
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
                    currentAdIdsBeingStatusToggled: state.currentAdIdsBeingStatusToggled
                      ..remove(
                        ad.id!,
                      ),
                    viewModels: [...state.viewModels]..[viewModelIndex] = AdViewModel(
                        data: viewModel.data.copyWith(
                          status: viewModel.data.status == AdStatusEnum.published ? AdStatusEnum.paused : AdStatusEnum.published,
                        ),
                      ),
                  );

                  _filter();

                  successfulTogglesCount++;

                  await onSuccess(
                    '',
                  );

                  // state.onAdFavoriteToggled?.call(
                  //   ad.id!,
                  //   !currentIsFavorited,
                  // );
                }
                if (!isSuccess) {
                  state = state.copyWith(
                    currentAdIdsBeingStatusToggled: state.currentAdIdsBeingStatusToggled
                      ..remove(
                        ad.id!,
                      ),
                  );

                  await onFailure(
                    'Error toggling ad status',
                    DialogTypeEnum.error,
                  );
                }
              },
            );
          }(),
      ],
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final String message;
    if (successfulTogglesCount == adsWithoutRedundantStatusToggle.length) {
      message = localizations.adsUpdatedSuccessfully;
    } else if (successfulTogglesCount > 0) {
      message = localizations.someAdsWereUpdatedSuccessfully;
    } else {
      message = localizations.someErrorHappened;
    }

    await onFinish(
      message,
    );
  }

  Future<void> editAd({
    required Ad ad,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await ref.adsToPublishAd(
      mode: PublishAdModeEnum.edit,
      ad: ad,
    );

    await _refreshAd(
      adId: ad.id!,
    );
  }

  Future<void> finishDraftAd({
    required Ad ad,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await ref.adsToPublishAd(
      mode: PublishAdModeEnum.draftFinish,
      ad: ad,
    );

    await _refreshAd(
      adId: ad.id!,
    );
  }

  Future<void> _refreshAd({
    required int adId,
  }) async {
    final adsService = ref.read(
      adsServiceProvider,
    );

    final result = await adsService.get(
      idParameter: adId,
    );

    result.fold(
      (
        Failure failure,
      ) {},
      (
        Ad ad,
      ) {
        final viewModelIndex = state.viewModels.indexWhere(
          (
            AdViewModel viewModel,
          ) {
            return viewModel.data.id == ad.id;
          },
        );

        if (viewModelIndex != -1) {
          state = state.copyWith(
            viewModels: [...state.viewModels]..[viewModelIndex] = AdViewModel(
                data: ad,
              ),
          );
          _filter();
        }
      },
    );
  }

  Future<void> deleteAds({
    required List<Ad> ads,
    required Future<void> Function(
      String message,
    ) onFinish,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final adsWithoutAdsBeingDeleted = state.adsWithoutAdsBeingDeleted(
      specificAds: ads,
    );

    final adIdsWithoutAdsBeingDeleted = adsWithoutAdsBeingDeleted.map(
      (
        Ad ad,
      ) {
        return ad.id!;
      },
    ).toList();

    if (state.isAllAdsBeingDeleted) {
      return;
    }

    state = state.copyWith(
      currentAdIdsBeingDeleted: state.currentAdIdsBeingDeleted
        ..addAll(
          adIdsWithoutAdsBeingDeleted,
        ),
    );

    int successfulDeletesCount = 0;

    final adsService = ref.read(
      adsServiceProvider,
    );

    await Future.wait(
      [
        for (final ad in adsWithoutAdsBeingDeleted)
          () async {
            final result = await adsService.deleteAd(
              ad: ad,
            );
            result.fold(
              (
                Failure failure,
              ) async {
                state = state.copyWith(
                  currentAdIdsBeingDeleted: state.currentAdIdsBeingDeleted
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
                  state = state.copyWith(
                    currentAdIdsBeingDeleted: state.currentAdIdsBeingDeleted
                      ..remove(
                        ad.id!,
                      ),
                  );

                  removeAds(
                    ads: [
                      ad,
                    ],
                  );

                  _filter();

                  successfulDeletesCount++;

                  await onSuccess(
                    '',
                  );

                  // state.onAdFavoriteToggled?.call(
                  //   ad.id!,
                  //   !currentIsFavorited,
                  // );
                }
                if (!isSuccess) {
                  state = state.copyWith(
                    currentAdIdsBeingDeleted: state.currentAdIdsBeingDeleted
                      ..remove(
                        ad.id!,
                      ),
                  );

                  await onFailure(
                    'Error deleting ad',
                    DialogTypeEnum.error,
                  );
                }
              },
            );
          }(),
      ],
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final String message;
    if (successfulDeletesCount == adsWithoutAdsBeingDeleted.length) {
      message = localizations.adsDeletedSuccessfully;
    } else if (successfulDeletesCount > 0) {
      message = localizations.someAdsWereDeletedSuccessfully;
    } else {
      message = localizations.someErrorHappened;
    }

    await onFinish(
      message,
    );
  }

  ///endregion Events
}
