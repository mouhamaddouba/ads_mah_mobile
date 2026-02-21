import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class AuthInfoUpdateRequestDto {
  final String username;
  final bool twoFactorEnabled;
  final int? governorateId;
  final int? cityId;
  final int? areaId;

  AuthInfoUpdateRequestDto({
    required this.username,
    required this.twoFactorEnabled,
    this.governorateId,
    this.cityId,
    this.areaId,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'username': username,
        'twoFactorEnabled': twoFactorEnabled,
        'governorateId': governorateId,
        'cityId': cityId,
        'areaId': areaId,
      };
}
