import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class AuthInfoUpdateRequestDto {
  final String username;
  final bool twoFactorEnabled;

  AuthInfoUpdateRequestDto({
    required this.username,
    required this.twoFactorEnabled,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'username': username,
        'twoFactorEnabled': twoFactorEnabled,
      };
}