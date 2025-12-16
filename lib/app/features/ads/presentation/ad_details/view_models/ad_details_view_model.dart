import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/view_models/user_info_view_model.dart';

import '../../../domain/entities/ad.dart';

class AdDetailsViewModel extends MockViewModel<AdDetailsViewModel> {
  final Ad data;

  AdDetailsViewModel({
    required this.data,
  });

  @override
  AdDetailsViewModel createDefaultObj() => AdDetailsViewModel.defaultObj();

  factory AdDetailsViewModel.defaultObj() => AdDetailsViewModel(
        data: Ad.defaultObj().copyWith(
          title: AppConstants.defaultShortString,
          priceText: AppConstants.defaultLongNumber.toString(),
          user: UserInfoViewModel.defaultObj().data,
          description: AppConstants.defaultLongString,
          // relevantAds: AdViewModel.defaultObj().mockData.map(
          //   (
          //     AdViewModel viewModel,
          //   ) {
          //     return viewModel.data;
          //   },
          // ).toList(),
        ),
      );
}