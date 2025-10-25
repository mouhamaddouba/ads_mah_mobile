import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';

import '../../../data/models/remote/auth_dto.dart';
import '../auth_data.dart';
import '../auth_tokens_data.dart';
import '../auth_user_data.dart';

extension AuthDtoExtensions on AuthDto {
  AuthData get toDomain => AuthData(
        user: AuthUserData.defaultObject(
            // email: '',
            // personalTitle: '',
            // firstName: '',
            // lastName: '',
            // dateOfBirth: '',
            // bio: '',
            // residenceLocation: '',
            // isOnlineVisible: '',
            // password: '',
            // isTwoFactorAuthEnabled: '',
            ),
        tokens: AuthTokensData(
          token: tokens.token,
          refreshToken: tokens.refreshToken,
        ),
      );
}