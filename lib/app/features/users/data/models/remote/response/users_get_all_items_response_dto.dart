import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class UsersGetAllItemsResponseDto {
  final String id;
  final String nickName;
  final String email;
  final String phoneNumber;
  final MediaDto? image;
  final String? info;

  UsersGetAllItemsResponseDto({
    required this.id,
    required this.nickName,
    required this.email,
    required this.phoneNumber,
    required this.image,
    required this.info,
  });

  factory UsersGetAllItemsResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      UsersGetAllItemsResponseDto(
        id: json['id'],
        nickName: json['nickName'],
        email: json['email'],
        phoneNumber: json['phoneNumber'],
        image: json['image'] == null
            ? null
            : MediaDto.fromJson(
                json['image'],
              ),
        info: json['info'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'nickName': nickName,
        'email': email,
        'phoneNumber': phoneNumber,
        'image': image?.toJson(),
        'info': info,
      };
}
