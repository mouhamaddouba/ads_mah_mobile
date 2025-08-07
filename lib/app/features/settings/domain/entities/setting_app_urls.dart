class SettingAppUrls {
  final String? telegram;
  final String? whatsApp;
  final String? googlePlay;
  final String? appStore;

  SettingAppUrls({
    required this.telegram,
    required this.whatsApp,
    required this.googlePlay,
    required this.appStore,
  });

  SettingAppUrls copyWith({
    String? telegram,
    String? whatsApp,
    String? googlePlay,
    String? appStore,
  }) =>
      SettingAppUrls(
        telegram: telegram ?? this.telegram,
        whatsApp: whatsApp ?? this.whatsApp,
        googlePlay: googlePlay ?? this.googlePlay,
        appStore: appStore ?? this.appStore,
      );

  factory SettingAppUrls.fromJson(
    Map<String, dynamic> json,
  ) =>
      SettingAppUrls(
        telegram: json['telegram'],
        whatsApp: json['whatsApp'],
        googlePlay: json['googlePlay'],
        appStore: json['appStore'],
      );

  Map<String, dynamic> toJson() => {
        'telegram': telegram,
        'whatsApp': whatsApp,
        'googlePlay': googlePlay,
        'appStore': appStore,
      };
}
