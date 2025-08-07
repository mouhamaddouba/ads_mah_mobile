enum AuthInfoPreferredMethodContactInfoEnum {
  telegram(
    key: 'telegram',
  ),
  whatsapp(
    key: 'whatsapp',
  ),
  email(
    key: 'email',
  ),
  ;

  final String key;

  const AuthInfoPreferredMethodContactInfoEnum({
    required this.key,
  });
}
