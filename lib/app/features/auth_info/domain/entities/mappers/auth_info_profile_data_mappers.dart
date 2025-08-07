import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
import '../../../data/models/remote/response/auth_info_profile_response_dto.dart';
import '../auth_info_profile_data.dart';
import '../auth_info_user_data.dart';

extension AuthInfoProfileDtoExtensions on AuthInfoProfileResponseDto {
  AuthInfoProfileData get toDomain => AuthInfoProfileData(
        user: AuthInfoUserData(
          id: user.id,
          nickName: user.nickName,
          email: user.email,
          phoneNumber: user.phoneNumber,
          countryCode: user.countryCode,
          image: user.image?.toDomain,
        ),
        device: null,
      );
}
