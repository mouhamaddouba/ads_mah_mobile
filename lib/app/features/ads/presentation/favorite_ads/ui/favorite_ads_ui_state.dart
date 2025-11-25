import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/favorite_ads/favorite_ads_tab_view_tab_bar_item_enum.dart';
import '../../../domain/entities/ad.dart';

@immutable
class FavoriteAdsUiState {
  final bool isLoadingFavoritedAds;
  final bool isLoadingFollowedUsers;
  final List<Ad> favoritedAds;
  final List<UserInfo> followedUsers;
  final FavoriteAdsTabViewTabBarItemEnum tabViewSelectedTab;
  final String selectedFavoritedAdsCategoryFilter;

  bool get isLoading => isLoadingFavoritedAds || isLoadingFollowedUsers;

  const FavoriteAdsUiState({
    required this.isLoadingFavoritedAds,
    required this.isLoadingFollowedUsers,
    required this.favoritedAds,
    required this.followedUsers,
    required this.tabViewSelectedTab,
    required this.selectedFavoritedAdsCategoryFilter,
  });

  FavoriteAdsUiState.defaultObj()
      : this(
          isLoadingFavoritedAds: true,
          isLoadingFollowedUsers: true,
          favoritedAds: const [],
          followedUsers: const [],
          tabViewSelectedTab: FavoriteAdsTabViewTabBarItemEnum.values.first,
          selectedFavoritedAdsCategoryFilter: '',
        );

  FavoriteAdsUiState copyWith({
    bool? isLoadingFavoritedAds,
    bool? isLoadingFollowedUsers,
    List<Ad>? favoritedAds,
    List<UserInfo>? followedUsers,
    FavoriteAdsTabViewTabBarItemEnum? tabViewSelectedTab,
    String? selectedFavoritedAdsCategoryFilter,
  }) =>
      FavoriteAdsUiState(
        isLoadingFavoritedAds: isLoadingFavoritedAds ?? this.isLoadingFavoritedAds,
        isLoadingFollowedUsers: isLoadingFollowedUsers ?? this.isLoadingFollowedUsers,
        favoritedAds: favoritedAds ?? this.favoritedAds,
        followedUsers: followedUsers ?? this.followedUsers,
        tabViewSelectedTab: tabViewSelectedTab ?? this.tabViewSelectedTab,
        selectedFavoritedAdsCategoryFilter:
            selectedFavoritedAdsCategoryFilter ?? this.selectedFavoritedAdsCategoryFilter,
      );
}