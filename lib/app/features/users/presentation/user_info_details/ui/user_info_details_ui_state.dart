import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/view_models/user_info_view_model.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/user_info_details_ratings_filter_enum.dart';
import '../../../core/values/enums/user_info_details_tab_view_tab_bar_item_enum.dart';

@immutable
class UserInfoDetailsUiState {
  final AuthUserData currentUser;
  final UserInfo user;
  final List<Category> categories;
  final bool isLoadingCurrentUser;
  final bool isLoadingUser;
  final bool isLoadingCategories;
  final String tabViewSelectedTabKey;
  final UserInfoDetailsRatingsFilterEnum selectedRatingFilter;

  const UserInfoDetailsUiState({
    required this.currentUser,
    required this.user,
    required this.categories,
    required this.isLoadingCurrentUser,
    required this.isLoadingUser,
    required this.isLoadingCategories,
    required this.tabViewSelectedTabKey,
    required this.selectedRatingFilter,
  });

  UserInfoDetailsUiState.defaultObj()
      : this(
          currentUser: AuthUserData.defaultObj(),
          user: UserInfoViewModel.defaultObj().data,
          categories: const [],
          isLoadingCurrentUser: true,
          isLoadingUser: true,
          isLoadingCategories: true,
          tabViewSelectedTabKey: UserInfoDetailsTabViewTabBarItemEnum.values.first.key,
          selectedRatingFilter: UserInfoDetailsRatingsFilterEnum.values.first,
        );

  UserInfoDetailsUiState copyWith({
    AuthUserData? currentUser,
    UserInfo? user,
    List<Category>? categories,
    bool? isLoadingCurrentUser,
    bool? isLoadingUser,
    bool? isLoadingCategories,
    String? tabViewSelectedTabKey,
    UserInfoDetailsRatingsFilterEnum? selectedRatingFilter,
  }) =>
      UserInfoDetailsUiState(
        currentUser: currentUser ?? this.currentUser,
        user: user ?? this.user,
        categories: categories ?? this.categories,
        isLoadingCurrentUser: isLoadingCurrentUser ?? this.isLoadingCurrentUser,
        isLoadingUser: isLoadingUser ?? this.isLoadingUser,
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
        tabViewSelectedTabKey: tabViewSelectedTabKey ?? this.tabViewSelectedTabKey,
        selectedRatingFilter: selectedRatingFilter ?? this.selectedRatingFilter,
      );
}