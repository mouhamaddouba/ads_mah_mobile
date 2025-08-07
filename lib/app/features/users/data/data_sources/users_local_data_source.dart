import 'package:ads_mah_mobile/app/features/users/data/models/remote/request/users_update_fcm_token_request_dto.dart';

abstract class UsersLocalDataSource {
  void updateFcmToken({
    required UsersUpdateFcmTokenRequestDto data,
  });
}

class UsersLocalDataSourceImpl implements UsersLocalDataSource {
  @override
  void updateFcmToken({required UsersUpdateFcmTokenRequestDto data}) {
    // TODO: implement updateFcmToken
  }
}
