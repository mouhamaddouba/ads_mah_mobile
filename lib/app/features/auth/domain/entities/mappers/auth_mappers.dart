import '../../../data/models/remote/auth_dto.dart';
import '../auth_data.dart';
import '../auth_tokens_data.dart';
import '../auth_user_data.dart';

extension AuthDtoExtensions on AuthDto {
  AuthData get toDomain => AuthData(
        user: AuthUserData.defaultObj(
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