enum AuthOneTimePasswordPurposeEnum {
  register(
    key: 'signup',
  ),
  resetPassword(
    key: 'resetPwd',
  ),
  ;

  final String key;

  const AuthOneTimePasswordPurposeEnum({
    required this.key,
  });
}