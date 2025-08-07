import 'package:ads_mah_mobile/app/features/auth_info/domain/entities/auth_info_user_data.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';

import '../../../data/models/remote/auth_info_dto.dart';
import '../auth_info_data.dart';
import '../auth_info_tokens_data.dart';

extension AuthInfoDtoExtensions on AuthInfoDto {
  AuthInfoData get toDomain => AuthInfoData(
        user: AuthInfoUserData(
          id: user.id,
          nickName: user.nickName,
          email: user.email,
          phoneNumber: user.phoneNumber,
          countryCode: user.countryCode,
          image: user.image?.toDomain,
        ),
        tokens: AuthInfoTokensData(
          token: tokens.token,
          refreshToken: tokens.refreshToken,
        ),
      );
}
