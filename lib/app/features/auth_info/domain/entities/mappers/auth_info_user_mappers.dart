import 'package:ads_mah_mobile/app/features/auth_info/domain/entities/auth_info_user_data.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';

import '../../../data/models/remote/auth_info_user_dto.dart';

extension AuthInfoDtoExtensions on AuthInfoUserDto {
  AuthInfoUserData get toDomain => AuthInfoUserData(
        id: id,
        nickName: nickName,
        email: email,
        phoneNumber: phoneNumber,
        countryCode: countryCode,
        image: image?.toDomain,
      );
}
