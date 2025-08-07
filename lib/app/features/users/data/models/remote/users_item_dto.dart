import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/review_info_dto.dart';

class UsersItemDto {
  final String id;
  final String nickName;
  final String email;
  final String? countryCode;
  final String phoneNumber;
  final MediaDto? image;
  final ReviewInfoDto reviewInfo;

  UsersItemDto({
    required this.id,
    required this.nickName,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.image,
    required this.reviewInfo,
  });

  factory UsersItemDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      UsersItemDto(
        id: json['id'],
        nickName: json['nickName'] ?? '',
        email: json['email'] ?? '',
        countryCode: json['countryCode'],
        phoneNumber: json['phoneNumber'] ?? '',
        image: json['image'] == null
            ? null
            : MediaDto.fromJson(
                json['image'],
              ),
        reviewInfo: json['reviewInfo'] == null
            ? ReviewInfoDto.defaultObj()
            : ReviewInfoDto.fromJson(
                json['reviewInfo'],
              ),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'nickName': nickName,
        'email': email,
        'countryCode': countryCode,
        'phoneNumber': phoneNumber,
        'image': image?.toJson(),
        'reviewInfo': reviewInfo.toJson(),
      };
}
