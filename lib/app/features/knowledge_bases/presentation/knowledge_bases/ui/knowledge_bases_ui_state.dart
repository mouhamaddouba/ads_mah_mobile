import 'dart:async';

import 'package:flutter/material.dart';
import 'package:swipe_refresh/swipe_refresh.dart';

import '../../../../../core/network_response/network_response.dart';
import '../view_models/knowledge_base_view_model.dart';

class KnowledgeBasesUiState {
  final List<KnowledgeBaseViewModel> viewModels;
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final String search;

  KnowledgeBasesUiState({
    required this.isLoading,
    required this.isPaging,
    required this.viewModels,
    required this.paging,
    required this.search,
  });

  KnowledgeBasesUiState.defaultObj()
      : this(
          isLoading: true,
          isPaging: false,
          viewModels: KnowledgeBaseViewModel.defaultObj().mockData,
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          search: '',
        );

  KnowledgeBasesUiState copyWith({
    List<KnowledgeBaseViewModel>? viewModels,
    bool? isLoading,
    bool? isPaging,
    ScrollController? scrollController,
    StreamController<SwipeRefreshState>? swipeController,
    Paging? paging,
    String? search,
  }) =>
      KnowledgeBasesUiState(
        viewModels: viewModels ?? this.viewModels,
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        search: search ?? this.search,
      );
}
