import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';
import 'package:uuid/uuid.dart';

import '../../../domain/entities/favorite.dart';

class FavoriteViewModel extends MockViewModel<FavoriteViewModel> {
  final Favorite data;

  FavoriteViewModel({
    required this.data,
  });

  @override
  FavoriteViewModel createDefaultObj() => FavoriteViewModel.defaultObj();

  factory FavoriteViewModel.defaultObj() => FavoriteViewModel(
        data: Favorite.defaultObj(),
      );
}
