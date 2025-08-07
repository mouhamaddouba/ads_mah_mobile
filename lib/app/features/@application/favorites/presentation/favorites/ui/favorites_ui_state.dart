import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';

import '../view_models/favorite_types_view_model.dart';
import '../view_models/favorite_view_model.dart';

class FavoritesUiState {
  final bool isLoading;
  final bool isPaging;
  final List<FavoriteViewModel> viewModels;
  final List<FavoriteTypesViewModel> favoriteTypesViewModels;
  final String favoriteType;
  final Paging paging;
  final String search;
  final String categoriesIds;
  final double longitude;
  final double latitude;
  final bool isGuest;

  FavoritesUiState({
    required this.isLoading,
    required this.isPaging,
    required this.viewModels,
    required this.favoriteTypesViewModels,
    required this.favoriteType,
    required this.paging,
    required this.search,
    required this.categoriesIds,
    required this.longitude,
    required this.latitude,
    required this.isGuest,
  });

  FavoritesUiState.defaultObj()
      : this(
          isLoading: true,
          isPaging: false,
          viewModels: FavoriteViewModel.defaultObj().mockData,
          favoriteTypesViewModels: [],
          favoriteType: '',
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          search: '',
          categoriesIds: '',
          longitude: 0,
          latitude: 0,
          isGuest: false,
        );

  FavoritesUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    List<FavoriteViewModel>? viewModels,
    List<FavoriteTypesViewModel>? favoriteTypesViewModels,
    String? favoriteType,
    Paging? paging,
    String? search,
    String? categoriesIds,
    double? longitude,
    double? latitude,
    bool? isGuest,
  }) =>
      FavoritesUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        viewModels: viewModels ?? this.viewModels,
        favoriteTypesViewModels: favoriteTypesViewModels ?? this.favoriteTypesViewModels,
        favoriteType: favoriteType ?? this.favoriteType,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        categoriesIds: categoriesIds ?? this.categoriesIds,
        longitude: longitude ?? this.longitude,
        latitude: latitude ?? this.latitude,
        isGuest: isGuest ?? this.isGuest,
      );
}
