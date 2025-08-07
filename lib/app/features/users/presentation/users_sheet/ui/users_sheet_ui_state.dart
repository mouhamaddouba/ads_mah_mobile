import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../view_models/user_view_model.dart';

@immutable
class UsersSheetUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final String? search;
  final String? roles;
  final String? departmentsCodes;
  final List<UserViewModel> viewModels;
  final List<UserViewModel> selectedViewModels;
  final bool isSelectionModeEnabled;
  final bool isSingleSelectionMode;
  final List<String> selectedIds;

  const UsersSheetUiState({
    required this.isLoading,
    required this.isPaging,
    required this.paging,
    required this.search,
    required this.roles,
    required this.departmentsCodes,
    required this.viewModels,
    required this.selectedViewModels,
    required this.isSelectionModeEnabled,
    required this.isSingleSelectionMode,
    required this.selectedIds,
  });

  static UsersSheetUiState defaultObj() => UsersSheetUiState(
        isLoading: false,
        isPaging: false,
        paging: Paging.defaultObj().copyWith(
          pageSize: 15,
        ),
        search: '',
        roles: '',
        departmentsCodes: '',
        viewModels: [],
        selectedViewModels: [],
        isSelectionModeEnabled: false,
        isSingleSelectionMode: false,
        selectedIds: [],
      );

  UsersSheetUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    String? search,
    String? roles,
    String? departmentsCodes,
    List<UserViewModel>? viewModels,
    List<UserViewModel>? selectedViewModels,
    bool? isSelectionModeEnabled,
    bool? isSingleSelectionMode,
    List<String>? selectedIds,
  }) =>
      UsersSheetUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        roles: roles ?? this.roles,
        departmentsCodes: departmentsCodes ?? this.departmentsCodes,
        viewModels: viewModels ?? this.viewModels,
        selectedViewModels: selectedViewModels ?? this.selectedViewModels,
        isSelectionModeEnabled: isSelectionModeEnabled ?? this.isSelectionModeEnabled,
        isSingleSelectionMode: isSingleSelectionMode ?? this.isSingleSelectionMode,
        selectedIds: selectedIds ?? this.selectedIds,
      );
}
