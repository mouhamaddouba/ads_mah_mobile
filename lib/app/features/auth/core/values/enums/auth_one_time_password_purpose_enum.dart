enum AuthOneTimePasswordPurposeEnum {
  register(
    key: 'signup',
  ),
  resetPassword(
    key: 'resetPwd',
  ),
  twoFactorAuthentication(
    key: 'enableTwoFactorAuth',
  ),
  ;

  final String key;

  const AuthOneTimePasswordPurposeEnum({
    required this.key,
  });
}