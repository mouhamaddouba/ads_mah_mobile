import 'package:flutter/material.dart';

import '../../../domain/entities/ads_filter_data.dart';
import '../../ads/ads_controller.dart';

@immutable
class AdsSearchUiState {
  final AdsController adsController;
  final bool isLoadingFilteredAds;

  // final bool isLoadingFilteredAdsNextChunk;
  final AdsFilterData adsFilterData;
  final int adsTotalCount;
  final int currentFetchedAdsCount;
  final int currentFetchedAdsChunk;

  bool get isLoading => isLoadingFilteredAds
      // || isLoadingFilteredAdsNextChunk
      ;

  const AdsSearchUiState({
    required this.adsController,
    required this.isLoadingFilteredAds,
    // required this.isLoadingFilteredAdsNextChunk,
    required this.adsFilterData,
    required this.adsTotalCount,
    required this.currentFetchedAdsCount,
    required this.currentFetchedAdsChunk,
  });

  AdsSearchUiState.defaultObj()
      : this(
          adsController: AdsController(),
          isLoadingFilteredAds: false,
          // isLoadingFilteredAdsNextChunk: false,
          adsFilterData: AdsFilterData.defaultObj(),
          adsTotalCount: -1,
          currentFetchedAdsCount: -1,
          currentFetchedAdsChunk: -1,
        );

  AdsSearchUiState copyWith({
    AdsController? adsController,
    bool? isLoadingFilteredAds,
    // bool? isLoadingFilteredAdsNextChunk,
    AdsFilterData? adsFilterData,
    int? adsTotalCount,
    int? currentFetchedAdsCount,
    int? currentFetchedAdsChunk,
  }) =>
      AdsSearchUiState(
        adsController: adsController ?? this.adsController,
        isLoadingFilteredAds: isLoadingFilteredAds ?? this.isLoadingFilteredAds,
        // isLoadingFilteredAdsNextChunk:
        //     isLoadingFilteredAdsNextChunk ?? this.isLoadingFilteredAdsNextChunk,
        adsFilterData: adsFilterData ?? this.adsFilterData,
        adsTotalCount: adsTotalCount ?? this.adsTotalCount,
        currentFetchedAdsCount: currentFetchedAdsCount ?? this.currentFetchedAdsCount,
        currentFetchedAdsChunk: currentFetchedAdsChunk ?? this.currentFetchedAdsChunk,
      );
}