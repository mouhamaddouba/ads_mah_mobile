enum SettingsAboutAppSectionEnum {
  aboutUsText(
    key: 'aboutUsText',
  ),
  termsConditionsText(
    key: 'termsConditionsText',
  ),
  privacyPolicyText(
    key: 'privacyPolicyText',
  ),
  ;

  final String key;

  const SettingsAboutAppSectionEnum({
    required this.key,
  });
}