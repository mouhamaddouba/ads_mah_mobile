enum AuthPurposeEnum {
  signup(
    key: 'signup',
  ),
  ;

  final String key;

  const AuthPurposeEnum({
    required this.key,
  });
}