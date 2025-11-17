import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad_image.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';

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
          user: AuthUserData.defaultObj().copyWith(
            username: AppConstants.defaultShortString,
          ),
          images: [
            AdImage(),
          ],
          boosts: [],
          title: AppConstants.defaultShortString,
          price: AppConstants.defaultShortNumber.toDouble(),
          location: null,
          formattedPublishedAt: AppConstants.defaultShortString,
        ),
      );
}