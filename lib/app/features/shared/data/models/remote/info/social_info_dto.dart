class SocialInfoDto {
  final String platform;
  final String url;
  final String handel;

  SocialInfoDto({
    required this.platform,
    required this.url,
    required this.handel,
  });

  factory SocialInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      SocialInfoDto(
        platform: json['platform'] ?? '',
        url: json['url'] ?? '',
        handel: json['handel'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'platform': platform,
        'url': url,
        'handel': handel,
      };
}
