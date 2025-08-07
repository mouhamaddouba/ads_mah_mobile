class MetadataResponseDto {
  final String? supportPhoneNumber; // HK
  final String? contactPhoneNumber; // DK
  final String? building; // DV
  final String? apartment; // SK
  final String? floor; // SV
  final String? companyAddress1;
  final String? companyAddress2;
  final String? supportEmail;
  final String? adminEmail;
  final String? whatsapp;
  final String? telegram;
  final String? country;
  final String? city;

  MetadataResponseDto({
    required this.supportPhoneNumber,
    required this.contactPhoneNumber,
    required this.building,
    required this.apartment,
    required this.floor,
    required this.companyAddress1,
    required this.companyAddress2,
    required this.supportEmail,
    required this.adminEmail,
    required this.whatsapp,
    required this.telegram,
    required this.country,
    required this.city,
  });

  factory MetadataResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      MetadataResponseDto(
        supportPhoneNumber: json['supportPhoneNumber'],
        contactPhoneNumber: json['contactPhoneNumber'],
        building: json['building'],
        apartment: json['apartment'],
        floor: json['floor'],
        companyAddress1: json['companyAddress1'],
        companyAddress2: json['companyAddress2'],
        supportEmail: json['supportEmail'],
        adminEmail: json['adminEmail'],
        whatsapp: json['whatsapp'],
        telegram: json['telegram'],
        country: json['country'],
        city: json['city'],
      );

  Map<String, dynamic> toJson() => {
        'supportPhoneNumber': supportPhoneNumber,
        'contactPhoneNumber': contactPhoneNumber,
        'building': building,
        'apartment': apartment,
        'floor': floor,
        'companyAddress1': companyAddress1,
        'companyAddress2': companyAddress2,
        'supportEmail': supportEmail,
        'adminEmail': adminEmail,
        'whatsapp': whatsapp,
        'telegram': telegram,
        'country': country,
        'city': city,
      };
}
