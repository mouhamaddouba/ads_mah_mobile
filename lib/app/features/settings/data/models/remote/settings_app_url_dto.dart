class SettingsAppUrlsDto {
  final String? telegram;
  final String? whatsApp;
  final String? googlePlay;
  final String? appStore;

  SettingsAppUrlsDto({
    required this.telegram,
    required this.whatsApp,
    required this.googlePlay,
    required this.appStore,
  });

  factory SettingsAppUrlsDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      SettingsAppUrlsDto(
        telegram: json['telegram'],
        whatsApp: json['whatsApp'],
        googlePlay: json['googlePlay'],
        appStore: json['appStore'],
      );
}
