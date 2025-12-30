class SettingAboutApp {
  final String? aboutUsText;
  final String? termsConditionsText;
  final String? privacyPolicyText;

  SettingAboutApp({
    required this.aboutUsText,
    required this.termsConditionsText,
    required this.privacyPolicyText,
  });

  factory SettingAboutApp.defaultObj() => SettingAboutApp(
        aboutUsText: '',
        termsConditionsText: '',
        privacyPolicyText: '',
      );

  SettingAboutApp copyWith({
    String? aboutUsText,
    String? termsConditionsText,
    String? privacyPolicyText,
  }) =>
      SettingAboutApp(
        aboutUsText: aboutUsText ?? this.aboutUsText,
        termsConditionsText: termsConditionsText ?? this.termsConditionsText,
        privacyPolicyText: privacyPolicyText ?? this.privacyPolicyText,
      );

  factory SettingAboutApp.fromJson(
    Map<String, dynamic> json,
  ) =>
      SettingAboutApp(
        aboutUsText: json['aboutUsText'] ?? '',
        termsConditionsText: json['termsConditionsText'] ?? '',
        privacyPolicyText: json['privacyPolicyText'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'aboutUsText': aboutUsText,
        'termsConditionsText': termsConditionsText,
        'privacyPolicyText': privacyPolicyText,
      };
}