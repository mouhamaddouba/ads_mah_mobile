import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import '../../core/enum/dashboard_page_enum.dart';

@immutable
class DashboardUiState {
  final bool isLoading;
  final bool isDrawerExpanded;
  final String selectedPageKey;

  const DashboardUiState({
    required this.isLoading,
    required this.isDrawerExpanded,
    required this.selectedPageKey,
  });

  DashboardUiState.defaultObj()
      : this(
          isLoading: false,
          isDrawerExpanded: true,
          selectedPageKey: DashboardPageEnum.home.key,
        );

  DashboardUiState copyWith({
    AdvancedDrawerController? drawerController,
    bool? isLoading,
    bool? isDrawerExpanded,
    String? selectedPageKey,
  }) =>
      DashboardUiState(
        isLoading: isLoading ?? this.isLoading,
        isDrawerExpanded: isDrawerExpanded ?? this.isDrawerExpanded,
        selectedPageKey: selectedPageKey ?? this.selectedPageKey,
      );
}
