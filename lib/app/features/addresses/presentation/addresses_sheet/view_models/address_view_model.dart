import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/address_info.dart';

import '../../../domain/entities/address.dart';

class AddressViewModel extends MockViewModel<AddressViewModel> {
  final Address data;
  final bool isSelected;

  AddressViewModel({
    required this.data,
    required this.isSelected,
  });

  @override
  AddressViewModel createDefaultObj() => AddressViewModel.defaultObj();

  factory AddressViewModel.defaultObj() => AddressViewModel(
        data: Address.defaultObj().copyWith(
          addressInfo: AddressInfo.defaultObj().copyWith(
            title: AppConstants.defaultShortString,
            streetName: AppConstants.defaultShortString,
            buildingName: AppConstants.defaultShortString,
            floor: AppConstants.defaultShortString,
          ),
        ),
        isSelected: false,
      );

  AddressViewModel copyWith({
    Address? data,
    bool? isSelected,
  }) =>
      AddressViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
