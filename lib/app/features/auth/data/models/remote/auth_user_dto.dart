import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class AuthUserDto {
  final String id;
  final String nickName;
  final String email;
  final String phoneNumber;
  final String apiKey;
  final List<String> roles;
  final List<String> permissions;
  final MediaDto? image;
  final bool twoFactorEnabled;
  final bool show2faQrCode;
  final String? authenticatorKey;
  final String? formattedKey;
  final List<String> topics;

  AuthUserDto({
    required this.id,
    required this.nickName,
    required this.email,
    required this.phoneNumber,
    required this.apiKey,
    required this.roles,
    required this.permissions,
    required this.image,
    required this.twoFactorEnabled,
    required this.show2faQrCode,
    required this.authenticatorKey,
    required this.formattedKey,
    required this.topics,
  });

  factory AuthUserDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthUserDto(
        id: json['id'],
        nickName: json['nickName'],
        email: json['email'],
        phoneNumber: json['phoneNumber'],
        apiKey: json['apiKey'],
        roles: List<String>.from(
          json['roles'],
        ),
        permissions: List<String>.from(
          json['permissions'],
        ),
        image: json['image'] != null
            ? MediaDto.fromJson(
                json['image'],
              )
            : null,
        twoFactorEnabled: json['twoFactorEnabled'],
        show2faQrCode: json['show2faQrCode'],
        authenticatorKey: json['authenticatorKey'] ?? '',
        formattedKey: json['formattedKey'] ?? '',
        topics: List<String>.from(
          json['topics'],
        ),
      );
}
