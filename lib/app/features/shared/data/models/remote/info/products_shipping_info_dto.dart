import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

import 'phone_number_info_dto.dart';

class ProductsShippingInfoDto {
  // Client
  final String clientFullName;
  final PhoneNumberInfoDto clientPhoneNumberInfo;
  final String clientCity;
  final String company;
  final String branch;

  // Delivery
  final String placeToShip;
  final String noticeNumber;
  final MediaDto? noticeImage;

  ProductsShippingInfoDto({
    required this.clientFullName,
    required this.clientPhoneNumberInfo,
    required this.clientCity,
    required this.company,
    required this.branch,
    required this.placeToShip,
    required this.noticeNumber,
    required this.noticeImage,
  });

  factory ProductsShippingInfoDto.defaultObj() => ProductsShippingInfoDto(
        clientFullName: '',
        clientPhoneNumberInfo: PhoneNumberInfoDto.defaultObj(),
        clientCity: '',
        company: '',
        branch: '',
        placeToShip: '',
        noticeNumber: '',
        noticeImage: null,
      );

  factory ProductsShippingInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      ProductsShippingInfoDto(
        clientFullName: json['clientFullName'],
        clientPhoneNumberInfo: PhoneNumberInfoDto.fromJson(
          json['clientPhoneNumberInfo'],
        ),
        clientCity: json['clientCity'],
        company: json['company'],
        branch: json['branch'],
        placeToShip: json['placeToShip'],
        noticeNumber: json['noticeNumber'],
        noticeImage: json['noticeImage'] != null
            ? MediaDto.fromJson(
                json['noticeImage'],
              )
            : null,
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'clientFullName': clientFullName,
        'clientPhoneNumberInfo': clientPhoneNumberInfo.toJson(),
        'clientCity': clientCity,
        'company': company,
        'branch': branch,
        'placeToShip': placeToShip,
        'noticeNumber': noticeNumber,
        'noticeImage': noticeImage?.toJson(),
      };
}
