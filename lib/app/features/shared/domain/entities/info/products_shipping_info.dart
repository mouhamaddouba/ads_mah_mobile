import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';

class ProductsShippingInfo {
  // Client
  final String clientFullName;
  final PhoneNumberInfo clientPhoneNumberInfo;
  final String clientCity;
  final String company;
  final String branch;

  // Delivery
  final String placeToShip;
  final String noticeNumber;
  final Media? noticeImage;

  ProductsShippingInfo({
    required this.clientFullName,
    required this.clientPhoneNumberInfo,
    required this.clientCity,
    required this.company,
    required this.branch,
    required this.placeToShip,
    required this.noticeNumber,
    required this.noticeImage,
  });

  factory ProductsShippingInfo.defaultObj() => ProductsShippingInfo(
        clientFullName: '',
        clientPhoneNumberInfo: PhoneNumberInfo.defaultObj(),
        clientCity: '',
        company: '',
        branch: '',
        placeToShip: '',
        noticeNumber: '',
        noticeImage: null,
      );

  ProductsShippingInfo copyWith({
    String? clientFullName,
    PhoneNumberInfo? clientPhoneNumberInfo,
    String? clientCity,
    String? company,
    String? branch,
    String? placeToShip,
    String? noticeNumber,
    Media? noticeImage,
  }) =>
      ProductsShippingInfo(
        clientFullName: clientFullName ?? this.clientFullName,
        clientPhoneNumberInfo: clientPhoneNumberInfo ?? this.clientPhoneNumberInfo,
        clientCity: clientCity ?? this.clientCity,
        company: company ?? this.company,
        branch: branch ?? this.branch,
        placeToShip: placeToShip ?? this.placeToShip,
        noticeNumber: noticeNumber ?? this.noticeNumber,
        noticeImage: noticeImage ?? this.noticeImage,
      );
}
