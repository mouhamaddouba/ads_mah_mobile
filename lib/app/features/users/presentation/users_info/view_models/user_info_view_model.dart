import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../domain/entities/user_info.dart';

class UserInfoViewModel extends MockViewModel<UserInfoViewModel> {
  final UserInfo data;

  UserInfoViewModel({
    required this.data,
  });

  @override
  UserInfoViewModel createDefaultObj() => UserInfoViewModel.defaultObj();

  factory UserInfoViewModel.defaultObj() => UserInfoViewModel(
        data: UserInfo.defaultObj().copyWith(
          username: AppConstants.defaultShortString,
        ),
      );
}