class SettingSocial {
  final String platform;
  final String value;

  SettingSocial({
    required this.platform,
    required this.value,
  });

  SettingSocial copyWith({
    String? platform,
    String? value,
  }) =>
      SettingSocial(
        platform: platform ?? this.platform,
        value: value ?? this.value,
      );

  factory SettingSocial.fromJson(
    Map<String, dynamic> json,
  ) =>
      SettingSocial(
        platform: json['platform'],
        value: json['value'],
      );

  Map<String, dynamic> toJson() => {
        'platform': platform,
        'value': value,
      };
}
