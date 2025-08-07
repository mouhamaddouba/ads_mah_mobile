import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class AuthInfoUserDto {
  final String id;
  final String nickName;
  final String email;
  final String phoneNumber;
  final String countryCode;
  final MediaDto? image;

  AuthInfoUserDto({
    required this.id,
    required this.nickName,
    required this.email,
    required this.phoneNumber,
    required this.countryCode,
    required this.image,
  });

  factory AuthInfoUserDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoUserDto(
        id: json['id'],
        nickName: json['nickName'],
        email: json['email'],
        phoneNumber: json['phoneNumber'],
        countryCode: json['countryCode'] ?? '',
        image: json['image'] != null
            ? MediaDto.fromJson(
                json['image'],
              )
            : null,
      );
}
