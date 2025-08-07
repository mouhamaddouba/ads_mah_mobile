import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class AuthInfoUpdateRequestDto {
  final String nickName;
  final MediaDto? image;
  final bool twoFactorEnabled;

  AuthInfoUpdateRequestDto({
    required this.nickName,
    required this.image,
    required this.twoFactorEnabled,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'nickName': nickName,
        'image': image?.toJson(),
        'twoFactorEnabled': twoFactorEnabled,
      };
}
