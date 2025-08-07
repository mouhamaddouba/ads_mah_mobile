import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

class AuthInfoUserData {
  final String id;
  final String nickName;
  final String email;
  final String phoneNumber;
  final String countryCode;
  final Media? image;

  AuthInfoUserData({
    required this.id,
    required this.nickName,
    required this.email,
    required this.phoneNumber,
    required this.countryCode,
    required this.image,
  });

  factory AuthInfoUserData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoUserData(
        id: json['id'],
        nickName: json['nickName'],
        email: json['email'],
        phoneNumber: json['phoneNumber'],
        countryCode: json['countryCode'] ?? '',
        image: json['image'] != null
            ? Media.fromJson(
                json['image'],
              )
            : null,
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'nickName': nickName,
        'email': email,
        'phoneNumber': phoneNumber,
        'countryCode': countryCode,
        'image': image?.toJson(),
      };

  AuthInfoUserData copyWith({
    String? id,
    String? nickName,
    String? email,
    String? phoneNumber,
    String? countryCode,
    Media? image,
    bool clearImage = false,
  }) =>
      AuthInfoUserData(
        id: id ?? this.id,
        nickName: nickName ?? this.nickName,
        email: email ?? this.email,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        countryCode: countryCode ?? this.countryCode,
        image: clearImage ? null : image ?? this.image,
      );
}
