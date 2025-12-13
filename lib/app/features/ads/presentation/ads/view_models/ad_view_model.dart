import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad_image.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';

import '../../../domain/entities/ad.dart';

class AdViewModel extends MockViewModel<AdViewModel> {
  final Ad data;

  AdViewModel({
    required this.data,
  });

  @override
  AdViewModel createDefaultObj() => AdViewModel.defaultObj();

  factory AdViewModel.defaultObj() => AdViewModel(
        data: Ad.defaultObj().copyWith(
          category: Category.defaultObj().copyWith(
            title: AppConstants.defaultShortString,
          ),
          user: UserInfo.defaultObj().copyWith(
            username: AppConstants.defaultShortString,
          ),
          images: [
            AdImage(),
          ],
          boosts: [],
          title: AppConstants.defaultShortString,
          priceText: AppConstants.defaultShortNumber.toString(),
          location: null,
          formattedPublishedAt: AppConstants.defaultShortString,
        ),
      );
}