import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../view_models/address_view_model.dart';

@immutable
class AddressesSheetUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final List<AddressViewModel> viewModels;

  const AddressesSheetUiState({
    required this.isLoading,
    required this.isPaging,
    required this.paging,
    required this.viewModels,
  });

  static AddressesSheetUiState defaultObj() => AddressesSheetUiState(
        isLoading: true,
        isPaging: false,
        paging: Paging.defaultObj().copyWith(
          pageSize: 15,
        ),
        viewModels: [],
      );

  AddressesSheetUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    List<AddressViewModel>? viewModels,
  }) =>
      AddressesSheetUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        viewModels: viewModels ?? this.viewModels,
      );
}
