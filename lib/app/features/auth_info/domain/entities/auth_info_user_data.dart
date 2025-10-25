import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

class AuthInfoUserData {
  final String id;
  final String username;
  final String email;
  final String phoneNumber;
  final String countryCode;

  AuthInfoUserData({
    required this.id,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.countryCode,
  });

  factory AuthInfoUserData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoUserData(
        id: json['id'],
        username: json['username'],
        email: json['email'],
        phoneNumber: json['phoneNumber'],
        countryCode: json['countryCode'] ?? '',
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'username': username,
        'email': email,
        'phoneNumber': phoneNumber,
        'countryCode': countryCode,
      };

  AuthInfoUserData copyWith({
    String? id,
    String? username,
    String? email,
    String? phoneNumber,
    String? countryCode,
    Media? image,
    bool clearImage = false,
  }) =>
      AuthInfoUserData(
        id: id ?? this.id,
        username: username ?? this.username,
        email: email ?? this.email,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        countryCode: countryCode ?? this.countryCode,
      );
}