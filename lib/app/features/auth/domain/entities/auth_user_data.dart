import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

class AuthUserData {
  final String id;
  final String username;
  final String email;
  final String phoneNumber;

  const AuthUserData({
    required this.id,
    required this.username,
    required this.email,
    required this.phoneNumber,
  });

  const AuthUserData.defaultObject()
      : this(
          id: '',
          username: '',
          email: '',
          phoneNumber: '',
        );

  factory AuthUserData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthUserData(
        id: json['id'],
        username: json['username'],
        email: json['email'],
        phoneNumber: json['phoneNumber'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
        'email': email,
        'phoneNumber': phoneNumber,
      };

  AuthUserData copyWith({
    String? id,
    String? username,
    String? email,
    String? phoneNumber,
  }) =>
      AuthUserData(
        id: id ?? this.id,
        username: username ?? this.username,
        email: email ?? this.email,
        phoneNumber: phoneNumber ?? this.phoneNumber,
      );
}