import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

class AuthUserData {
  final String id;
  final String nickName;
  final String email;
  final String phoneNumber;
  final String apiKey;
  final List<String> roles;
  final List<String> permissions;
  final Media? image;
  final bool twoFactorEnabled;
  final bool show2faQrCode;
  final String? authenticatorKey;
  final String? formattedKey;
  final List<String> topics;

  AuthUserData({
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

  factory AuthUserData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthUserData(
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
            ? Media.fromJson(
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

  Map<String, dynamic> toJson() => {
        'id': id,
        'nickName': nickName,
        'email': email,
        'phoneNumber': phoneNumber,
        'apiKey': apiKey,
        'roles': roles,
        'permissions': permissions,
        'image': image?.toJson(),
        'twoFactorEnabled': twoFactorEnabled,
        'show2faQrCode': show2faQrCode,
        'authenticatorKey': authenticatorKey,
        'formattedKey': formattedKey,
        'topics': topics,
      };

  AuthUserData copyWith({
    String? id,
    String? nickName,
    String? email,
    String? phoneNumber,
    String? apiKey,
    List<String>? roles,
    List<String>? permissions,
    Media? image,
    bool clearImage = false,
    bool? twoFactorEnabled,
    bool? show2faQrCode,
    String? authenticatorKey,
    String? formattedKey,
    List<String>? topics,
  }) =>
      AuthUserData(
        id: id ?? this.id,
        nickName: nickName ?? this.nickName,
        email: email ?? this.email,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        apiKey: apiKey ?? this.apiKey,
        roles: roles ?? this.roles,
        permissions: permissions ?? this.permissions,
        image: clearImage ? null : image ?? this.image,
        twoFactorEnabled: twoFactorEnabled ?? this.twoFactorEnabled,
        show2faQrCode: show2faQrCode ?? this.show2faQrCode,
        authenticatorKey: authenticatorKey ?? this.authenticatorKey,
        formattedKey: formattedKey ?? this.formattedKey,
        topics: topics ?? this.topics,
      );
}
