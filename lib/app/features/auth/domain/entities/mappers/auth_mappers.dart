import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';

import '../../../data/models/remote/auth_dto.dart';
import '../auth_data.dart';
import '../auth_tokens_data.dart';
import '../auth_user_data.dart';

extension AuthDtoExtensions on AuthDto {
  AuthData get toDomain => AuthData(
        user: AuthUserData(
          id: user.id,
          username: user.username,
          email: user.email,
          phoneNumber: user.phoneNumber,
        ),
        tokens: AuthTokensData(
          token: tokens.token,
          refreshToken: tokens.refreshToken,
        ),
      );
}