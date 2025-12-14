import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/my_ads/my_ads_tab_view_tab_bar_item_enum.dart';
import '../../../domain/entities/ad.dart';

@immutable
class MyAdsUiState {
  // final bool isLoadingCurrentUser;
  final bool isLoadingAds;
  final AuthUserData currentUser;
  final List<Ad> ads;
  final MyAdsTabViewTabBarItemEnum tabViewSelectedTab;

  const MyAdsUiState({
    // required this.isLoadingCurrentUser,
    required this.isLoadingAds,
    required this.currentUser,
    required this.ads,
    required this.tabViewSelectedTab,
  });

  MyAdsUiState.defaultObj()
      : this(
          // isLoadingCurrentUser: true,
          isLoadingAds: true,
          currentUser: AuthUserData.defaultObj(),
          ads: const [],
          tabViewSelectedTab: MyAdsTabViewTabBarItemEnum.values.first,
        );

  MyAdsUiState copyWith({
    // bool? isLoadingCurrentUser,
    bool? isLoadingAds,
    AuthUserData? currentUser,
    List<Ad>? ads,
    MyAdsTabViewTabBarItemEnum? tabViewSelectedTab,
  }) =>
      MyAdsUiState(
        // isLoadingCurrentUser: isLoadingCurrentUser ?? this.isLoadingCurrentUser,
        isLoadingAds: isLoadingAds ?? this.isLoadingAds,
        currentUser: currentUser ?? this.currentUser,
        ads: ads ?? this.ads,
        tabViewSelectedTab: tabViewSelectedTab ?? this.tabViewSelectedTab,
      );
}