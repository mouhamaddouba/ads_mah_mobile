class SocialInfo {
  final String platform;
  final String url;
  final String handel;

  SocialInfo({
    required this.platform,
    required this.url,
    required this.handel,
  });

  SocialInfo.defaultObj()
      : this(
          platform: '',
          url: '',
          handel: '',
        );

  factory SocialInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      SocialInfo(
        platform: json['platform'] ?? '',
        url: json['url'] ?? '',
        handel: json['handel'] ?? '',
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'platform': platform,
        'url': url,
        'handel': handel,
      };

  SocialInfo copyWith({
    String? platform,
    String? url,
    String? handel,
  }) =>
      SocialInfo(
        platform: platform ?? this.platform,
        url: url ?? this.url,
        handel: handel ?? this.handel,
      );
}
