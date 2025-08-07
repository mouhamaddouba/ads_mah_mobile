import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../../../domain/entities/address.dart';

@immutable
class AddressesUpsertSheetUiState {
  final bool isLoading;
  final Address address;

  const AddressesUpsertSheetUiState({
    required this.isLoading,
    required this.address,
  });

  static AddressesUpsertSheetUiState defaultObj() => AddressesUpsertSheetUiState(
        isLoading: false,
        address: Address.defaultObj(),
      );

  AddressesUpsertSheetUiState copyWith({
    bool? isLoading,
    Address? address,
  }) =>
      AddressesUpsertSheetUiState(
        isLoading: isLoading ?? this.isLoading,
        address: address ?? this.address,
      );
}
