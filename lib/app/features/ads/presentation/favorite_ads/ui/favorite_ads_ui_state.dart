import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/favorite_ads/favorite_ads_tab_view_tab_bar_item_enum.dart';
import '../../../domain/entities/ad.dart';

@immutable
class FavoriteAdsUiState {
  final bool isLoadingCurrentUser;
  final bool isLoadingFavoritedAds;
  final bool isLoadingFollowedUsers;
  final AuthUserData currentUser;
  final List<Ad> favoritedAds;
  final List<UserInfo> followedUsers;
  final FavoriteAdsTabViewTabBarItemEnum tabViewSelectedTab;

  List<Ad> get followedUsersAds {
    return followedUsers
        .expand(
          (
            UserInfo user,
          ) =>
              user.postedAds!,
        )
        .toList();
  }

  bool get isLoading => isLoadingFavoritedAds || isLoadingFollowedUsers;

  const FavoriteAdsUiState({
    required this.isLoadingCurrentUser,
    required this.isLoadingFavoritedAds,
    required this.isLoadingFollowedUsers,
    required this.currentUser,
    required this.favoritedAds,
    required this.followedUsers,
    required this.tabViewSelectedTab,
  });

  FavoriteAdsUiState.defaultObj()
      : this(
          isLoadingCurrentUser: true,
          isLoadingFavoritedAds: false,
          isLoadingFollowedUsers: false,
          currentUser: AuthUserData.defaultObj(),
          favoritedAds: const [],
          followedUsers: const [],
          tabViewSelectedTab: FavoriteAdsTabViewTabBarItemEnum.values.first,
        );

  FavoriteAdsUiState copyWith({
    bool? isLoadingCurrentUser,
    bool? isLoadingFavoritedAds,
    bool? isLoadingFollowedUsers,
    AuthUserData? currentUser,
    List<Ad>? favoritedAds,
    List<UserInfo>? followedUsers,
    FavoriteAdsTabViewTabBarItemEnum? tabViewSelectedTab,
  }) =>
      FavoriteAdsUiState(
        isLoadingCurrentUser: isLoadingCurrentUser ?? this.isLoadingCurrentUser,
        isLoadingFavoritedAds: isLoadingFavoritedAds ?? this.isLoadingFavoritedAds,
        isLoadingFollowedUsers: isLoadingFollowedUsers ?? this.isLoadingFollowedUsers,
        currentUser: currentUser ?? this.currentUser,
        favoritedAds: favoritedAds ?? this.favoritedAds,
        followedUsers: followedUsers ?? this.followedUsers,
        tabViewSelectedTab: tabViewSelectedTab ?? this.tabViewSelectedTab,
      );
}